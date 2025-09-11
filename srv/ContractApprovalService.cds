using GMSNOMINATIONS_SRV from './external/GMSNOMINATIONS_SRV.cds';
using {GMS_CONFIG} from './external/GMS_CONFIG';
using Z_PURCHASEHEADER_CDS from './external/Z_PURCHASEHEADER_CDS.cds';
using ZTRACKTRACE_VALUEHELP_SRV from './external/ZTRACKTRACE_VALUEHELP_SRV.cds';

service ContractApprovalService {

     entity zpurchaseOrder_Tracktrace as projection on ZTRACKTRACE_VALUEHELP_SRV.zpurchaseOrder_Tracktrace
    {        key PurchaseOrder, Material, Plant, Storage, PoQuantity, Unit, Vendor, DeliveryDate     }    
;

    entity Z_Purchaseheader as projection on Z_PURCHASEHEADER_CDS.Z_Purchaseheader
    {        key PurchasingDocumentNumber, CompanyCode, PurchasingDocumentCategory, purchasOrderType, Bsakz, Loekz, Statu, Aedat, Ernam ,to_POItem     }    
;
    
    entity Z_Purchaseitem as projection on Z_PURCHASEHEADER_CDS.Z_Purchaseitem
    {        key PurchasingDocumentNumber, key ItemNumberofPurchasingDocument, Loekz, RFQstatus, Aedat, MaterialNumber, Ematn, CompanyCode, Plant, StorageLocation, Netprice, Taxamount, NetOdrerValue, DisCountedNetOdrer, DisCountedNetRound     }    
;


    
    entity xGMSxFETCHNOMINATION as projection on GMSNOMINATIONS_SRV.xGMSxFETCHNOMINATION
    {        key Vbeln, key Item, key Versn, key Delivery_Point, key Redelivery_Point, key Material, key Delivery_Dcq, key Redelivery_Dcq, key Valid_From_DCQ, key Valid_To_DCQ, key Clause_Code, Profile, Contract_Description, UOM, Auart, Partner, Valid_From_Cont, Valid_To_Cont, Calculated_Value, Contracttype, SoldToParty, Type, CorrespondingDocNo     }    
; 
 entity serviceProfileParametersItems as projection on GMS_CONFIG.serviceProfileParametersItems;
    entity serviceParametersItems as projection on GMS_CONFIG.serviceParametersItems;
      entity zvendor_tracktrace as projection on ZTRACKTRACE_VALUEHELP_SRV.zvendor_tracktrace
    {        key VendorNo, VendorName     }    
;

    function getContractByCustomer(SoldToParty : String)                                                           returns array of String;
    function getContractDetail(Vbeln : String, Material : String, Redelivery_Point : String)                          returns array of String;
    function getAllcontractData() returns array of String;
    function getPOData(PurchasingDocumentNumber:String) returns array of String;
    function getPurcahseData()returns  array of String;


}