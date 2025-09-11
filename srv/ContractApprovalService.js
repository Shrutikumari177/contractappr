const cds = require('@sap/cds');

module.exports = async (srv) => {
    const externalService = await cds.connect.to('GMS_CONFIG');
    const ZTRACKTRACE_VALUEHELP_SRV = await cds.connect.to("ZTRACKTRACE_VALUEHELP_SRV");
    srv.on('READ', 'zpurchaseOrder_Tracktrace', req => ZTRACKTRACE_VALUEHELP_SRV.run(req.query));
          srv.on('READ', 'zvendor_tracktrace', req => ZTRACKTRACE_VALUEHELP_SRV.run(req.query)); 

    const Z_PURCHASEHEADER_CDS = await cds.connect.to("Z_PURCHASEHEADER_CDS");
    srv.on('READ', 'Z_Purchaseheader', req => Z_PURCHASEHEADER_CDS.run(req.query));
    srv.on('READ', 'Z_Purchaseitem', req => Z_PURCHASEHEADER_CDS.run(req.query));

    srv.on('READ', 'serviceProfileParametersItems', async (req) => {
        try {
            const query = SELECT.from('serviceProfileParametersItems');

            if (req.query.SELECT.where) {
                query.where(req.query.SELECT.where);
            }

            const result = await externalService.run(query);
            return result;
        } catch (err) {
            console.error('Error fetching data from external service:', err);
            req.error(500, 'Failed to fetch data from external service.');
        }
    });
    srv.on('READ', 'serviceParametersItems', async (req) => {
        try {
            const query = SELECT.from('serviceParametersItems');

            if (req.query.SELECT.where) {
                query.where(req.query.SELECT.where);
            }

            const result = await externalService.run(query);
            return result;
        } catch (err) {
            console.error('Error fetching data from external service:', err);
            req.error(500, 'Failed to fetch data from external service.');
        }
    });
    const GMSNOMINATIONS_SRV = await cds.connect.to("GMSNOMINATIONS_SRV");
    srv.on('READ', 'xGMSxFETCHNOMINATION', req => GMSNOMINATIONS_SRV.run(req.query));


    srv.on('getAllcontractData', async (req) => {
        const GMSData = await GMSNOMINATIONS_SRV.run(
            SELECT.from('xGMSxFETCHNOMINATION').columns(
                'Vbeln', 'Item', 'Material', 'Redelivery_Point',
                'Redelivery_Dcq', 'Contracttype', 'Auart'
            )
        );

        const unique = [];
        const seen = new Set();

        for (const row of GMSData) {
            if (!seen.has(row.Vbeln)) {
                seen.add(row.Vbeln);
                unique.push(row);
            }
        }

        unique.sort((a, b) => {
            if (a.Contracttype === "S" && b.Contracttype !== "S") return -1;
            if (a.Contracttype !== "S" && b.Contracttype === "S") return 1;

            return Number(b.Vbeln) - Number(a.Vbeln);
        });

        return unique;
    });



    srv.on('getContractDetail', async (req) => {
        const { Vbeln, Material, Redelivery_Point } = req.data;
        const clean = (val) => typeof val === 'string' ? val.trim().replace(/^['"]|['"]$/g, '') : val;
        const cleanRedeliveryPoint = clean(Redelivery_Point);

        const GMSData = await GMSNOMINATIONS_SRV.run(
            SELECT.from('xGMSxFETCHNOMINATION').columns(
                'Vbeln', 'Item', 'Material', 'Redelivery_Point', 'Delivery_Point',
                'Delivery_Dcq', 'Redelivery_Dcq', 'Valid_From_DCQ', 'Valid_To_DCQ',
                'Calculated_Value', 'Clause_Code', 'SoldToParty', 'UOM', 'Contracttype',
                'Profile', 'Contract_Description', 'Auart', 'CorrespondingDocNo',
                'Valid_From_Cont', 'Valid_To_Cont'
            ).where({ Vbeln })
        );

        if (!GMSData?.length) return null;

        const relevantData = GMSData.filter(
            d => d.Material === Material && d.Redelivery_Point === cleanRedeliveryPoint
        );
        console.log("relevantData", relevantData)
        if (!relevantData.length) return null;

        const selected = relevantData[0];

        const contractFromDate = selected.Valid_From_Cont ? new Date(selected.Valid_From_Cont) : null;
        const contractToDate = selected.Valid_To_Cont ? new Date(selected.Valid_To_Cont) : null;

        const clauseGroups = groupClauses(relevantData);
        const validClauses = getValidClauses(clauseGroups, contractFromDate, contractToDate);




        const {
            Delivery_Point: originalDeliveryPoint,
            Delivery_Dcq: originalDeliveryDcq,
            Redelivery_Dcq, Valid_From_DCQ, Valid_To_DCQ,
            SoldToParty, UOM, Contracttype, Profile, Contract_Description,
            Auart, CorrespondingDocNo, Item, Valid_From_Cont, Valid_To_Cont
        } = selected;

        const serviceProfileData = await externalService.run(
            SELECT.from('serviceProfileParametersItems').columns(
                'serviceProfileName', 'checkedParameter', 'Nomination_Relevant',
                'serviceParameter', 'uniqueID'
            ).where({
                serviceProfileName: Profile,
                checkedParameter: true,
                Nomination_Relevant: true
            })
        );


        const { serviceParamMap, uniqueIdMap, uniqueIDsToFetch } = buildParamMaps(serviceProfileData);
        const uniqueData = [];
        const labelMap = new Map();

        validClauses.forEach(({ Clause_Code, Calculated_Value }) => {
            if (Clause_Code) {
                mapClauseToParam(uniqueData, Clause_Code.trim(), String(Calculated_Value || ""), serviceParamMap, uniqueIdMap, uniqueIDsToFetch, labelMap);
            }
        });

        let purchaseDeliveryPoint = "", purchaseDeliveryDcq = "", purchasePartner = "", PurchaseDocType = "";

        if (CorrespondingDocNo) {
            const purchaseData = await GMSNOMINATIONS_SRV.run(
                SELECT.from('xGMSxFETCHNOMINATION').columns(
                    'Vbeln', 'Delivery_Point', 'Delivery_Dcq', 'Clause_Code',
                    'Calculated_Value', 'Partner', 'Contracttype',
                    'Valid_From_DCQ', 'Valid_To_DCQ', 'Valid_From_Cont', 'Valid_To_Cont'
                ).where({ Vbeln: CorrespondingDocNo })
            );

            if (purchaseData?.length) {
                const purchaseFrom = purchaseData[0].Valid_From_Cont ? new Date(purchaseData[0].Valid_From_Cont) : null;
                const purchaseTo = purchaseData[0].Valid_To_Cont ? new Date(purchaseData[0].Valid_To_Cont) : null;
                const purchaseGroups = groupClauses(purchaseData);
                const validPurchaseClauses = getValidClauses(purchaseGroups, purchaseFrom, purchaseTo);

                validPurchaseClauses.forEach(({ Clause_Code, Calculated_Value }) => {
                    if (Clause_Code) {
                        mapClauseToParam(uniqueData, Clause_Code.trim(), String(Calculated_Value || ""), serviceParamMap, uniqueIdMap, uniqueIDsToFetch, labelMap);
                    }
                });

                const pd = purchaseData[0];
                purchaseDeliveryPoint = pd.Delivery_Point;
                purchaseDeliveryDcq = pd.Delivery_Dcq;
                purchasePartner = pd.Partner;
                PurchaseDocType = pd.Contracttype;
            }
        }

        if (uniqueIDsToFetch.size > 0) {
            try {

                const uniqueIDsArray = Array.from(uniqueIDsToFetch);

                const labelsQuery = SELECT.from('serviceParametersItems')
                    .columns('uniqueID', 'serviceParameterLabel')
                    .where({ uniqueID: { in: uniqueIDsArray } });


                const labelsResult = await externalService.run(labelsQuery);

                console.log("Labels fetched:", JSON.stringify(labelsResult));

                if (labelsResult?.length) {
                    labelsResult.forEach(item => {
                        labelMap.set(item.uniqueID, item.serviceParameterLabel || "");

                    });
                }
            } catch (error) {
                console.warn("Error fetching labels from serviceParametersItems:", error.message);
            }
        }


        uniqueData.forEach(item => {
            item.codelabel = labelMap.get(item.uniqueID) || item.ServiceParameter || "";
        });

        console.log("Final data being returned:", uniqueData);

        return {
            Vbeln,
            Item,
            Material,
            Redelivery_Point: cleanRedeliveryPoint,
            Delivery_Point: purchaseDeliveryPoint || originalDeliveryPoint,
            Delivery_Dcq: purchaseDeliveryDcq || originalDeliveryDcq,
            Redelivery_Dcq,
            Valid_From_DCQ,
            Valid_To_DCQ,
            Valid_From_Cont,
            Valid_To_Cont,
            SoldToParty,
            UOM,
            Contracttype,
            Profile,
            Contract_Description,
            Auart,
            PurchaseDocNo: CorrespondingDocNo,
            Partner: purchasePartner,
            PurchaseDocType: PurchaseDocType,
            data: uniqueData // All clauses from both sales & purchase
        };
    });

    function groupClauses(data) {
        const map = {};
        data.forEach(item => {
            if (!item.Clause_Code) return;
            const code = item.Clause_Code.trim();
            if (!map[code]) map[code] = [];
            map[code].push(item);
        });
        return map;
    }
    function getValidClauses(clauseMap, fromDate, toDate) {
        const now = new Date();
        const results = [];

        for (const code in clauseMap) {
            let entries = clauseMap[code].filter(e => {
                const validFrom = new Date(e.Valid_From_DCQ);
                const validTo = new Date(e.Valid_To_DCQ);
                return validFrom <= now && validTo >= now;
            });

            if (fromDate && toDate) {
                const fromDateObj = new Date(fromDate);
                const toDateObj = new Date(toDate);

                entries = entries.filter(e => {
                    const validFrom = new Date(e.Valid_From_DCQ);
                    const validTo = new Date(e.Valid_To_DCQ);

                    return validFrom <= toDateObj && validTo >= fromDateObj;
                });
            }

            if (entries.length) {
                entries.sort((a, b) => new Date(a.Valid_From_DCQ) - new Date(b.Valid_From_DCQ));
                results.push(entries[0]);
            }
        }

        return results;
    }




    function buildParamMaps(params) {
        const serviceParamMap = new Map();
        const uniqueIdMap = new Map();
        const uniqueIDsToFetch = new Set();

        params.forEach(p => {
            serviceParamMap.set(p.serviceParameter, p.uniqueID);
            serviceParamMap.set(p.serviceParameter.toLowerCase(), p.uniqueID);

            uniqueIdMap.set(p.uniqueID, p.serviceParameter);
            uniqueIdMap.set(p.uniqueID.toLowerCase(), p.serviceParameter);

            if (p.uniqueID) {
                uniqueIDsToFetch.add(p.uniqueID);
            }
        });

        return { serviceParamMap, uniqueIdMap, uniqueIDsToFetch };
    }

    function mapClauseToParam(resultArray, clauseCode, value, paramMap, idMap, fetchSet, labelMap) {
        const lower = clauseCode.toLowerCase();
        let serviceParam = null, uniqueID = null;

        if (idMap.has(clauseCode) || idMap.has(lower)) {
            uniqueID = clauseCode;
            serviceParam = idMap.get(clauseCode) || idMap.get(lower);
        } else if (paramMap.has(clauseCode) || paramMap.has(lower)) {
            serviceParam = clauseCode;
            uniqueID = paramMap.get(clauseCode) || paramMap.get(lower);
        }

        if (serviceParam && uniqueID && !resultArray.some(e => e.Clause_Code === clauseCode && e.Calculated_Value === value)) {
            fetchSet.add(uniqueID);
            resultArray.push({
                Calculated_Value: value,
                Clause_Code: clauseCode,
                ServiceParameter: serviceParam,
                uniqueID: uniqueID,
                codelabel: labelMap.get(uniqueID) || serviceParam
            });
        }
    }

    srv.on('getContractByCustomer', async (req) => {
        try {

            const { SoldToParty } = req.data;



            const query = SELECT.from('xGMSxFETCHNOMINATION')
                .columns('Vbeln', 'Contract_Description', 'Material', 'Redelivery_Point')
                .where({
                    SoldToParty: SoldToParty,

                });


            const resultRes = await GMSNOMINATIONS_SRV.run(query);

            const uniqueResults = [...new Map(resultRes.map(item => [item.Vbeln, item])).values()];


            return uniqueResults;

        } catch (error) {

            req.error(500, error);
            return [];
        }

    });

    srv.on('getPOData', async (req) => {
        const { PurchasingDocumentNumber } = req.data;

        if (!PurchasingDocumentNumber) {
            return req.reject(400, 'PurchasingDocumentNumber is mandatory');
        }

        try {
            // 1️⃣ Get header + items
            const query = SELECT.from('Z_Purchaseheader')
                .columns([
                    '*',
                    { ref: ['to_POItem'], expand: ['*'] }
                ])
                .where({ PurchasingDocumentNumber });

            const results = await Z_PURCHASEHEADER_CDS.run(query);

            let flatResults = [];
            results.forEach(header => {
                if (header.to_POItem && header.to_POItem.length) {
                    header.to_POItem.forEach(item => {
                        flatResults.push({
                            PurchasingDocumentNumber: header.PurchasingDocumentNumber,
                            CompanyCode: header.CompanyCode,
                            PurchasingDocumentCategory: header.PurchasingDocumentCategory,
                            purchasOrderType: header.purchasOrderType,
                            Bsakz: header.Bsakz,
                            Loekz: header.Loekz,
                            Statu: header.Statu,
                            Aedat: header.Aedat,
                            Ernam: header.Ernam,

                            ItemNumber: item.ItemNumberofPurchasingDocument,
                            MaterialNumber: item.MaterialNumber,
                            Ematn: item.Ematn,
                            Plant: item.Plant,
                            StorageLocation: item.StorageLocation,
                            Netprice: item.Netprice,
                            Taxamount: item.Taxamount,
                            NetOdrerValue: item.NetOdrerValue,
                            DisCountedNetOdrer: item.DisCountedNetOdrer,
                            DisCountedNetRound: item.DisCountedNetRound
                        });
                    });
                } else {
                    flatResults.push({
                        PurchasingDocumentNumber: header.PurchasingDocumentNumber,
                        CompanyCode: header.CompanyCode,
                        PurchasingDocumentCategory: header.PurchasingDocumentCategory,
                        purchasOrderType: header.purchasOrderType,
                        Bsakz: header.Bsakz,
                        Loekz: header.Loekz,
                        Statu: header.Statu,
                        Aedat: header.Aedat,
                        Ernam: header.Ernam
                    });
                }
            });

            const queryPO = SELECT.from('zpurchaseOrder_Tracktrace')
                .columns('*')
                .where({ PurchaseOrder: PurchasingDocumentNumber });

            const resultPo = await ZTRACKTRACE_VALUEHELP_SRV.run(queryPO);

            let enrichedResults = flatResults.map(row => {
                const match = resultPo.find(
                    po => po.PurchaseOrder === row.PurchasingDocumentNumber &&
                        po.Material === row.MaterialNumber
                );
                return match ? { ...row, ...match } : row;
            });


            return enrichedResults;

        } catch (err) {
            console.error(err);
            return req.reject(500, 'Failed to fetch PO data');
        }
    });
   srv.on('getPurcahseData', async (req) => {
    try {
        const query = SELECT.from('zpurchaseOrder_Tracktrace')
            .columns('PurchaseOrder', 'Vendor','Material','Plant','PoQuantity','DeliveryDate');

        const resultRes = await ZTRACKTRACE_VALUEHELP_SRV.run(query);

        const uniqueResults = [...new Map(resultRes.map(item => [item.PurchaseOrder, item])).values()];

        // 2. Fetch vendor names for all vendor numbers found
        const vendorNos = uniqueResults.map(item => item.Vendor).filter(Boolean);

        let vendorNames = [];
        if (vendorNos.length > 0) {
            const queryvendor = SELECT.from('zvendor_tracktrace')
                .columns('VendorNo', 'VendorName')
                .where({ VendorNo: { in: vendorNos } });

            vendorNames = await ZTRACKTRACE_VALUEHELP_SRV.run(queryvendor);
        }

        // 3. Enrich results with VendorName
        const enrichedResults = uniqueResults.map(po => {
            const vendor = vendorNames.find(v => v.VendorNo === po.Vendor);
            return {
                ...po,
                VendorName: vendor ? vendor.VendorName : ""
            };
        });

        return enrichedResults;

    } catch (error) {
        req.error(500, error);
        return [];
    }
});



  
}