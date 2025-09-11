/* checksum : 8c603d2e587ee49bf8b1fd20add6d789 */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.message.scope.supported : 'true'
@sap.supported.formats : 'atom json xlsx'
service Z_PURCHASEHEADER_CDS {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Purchase Header'
  entity Z_Purchaseheader {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Document'
    @sap.quickinfo : 'Purchasing Document Number'
    key PurchasingDocumentNumber : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Company Code'
    CompanyCode : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purch. Doc. Category'
    @sap.quickinfo : 'Purchasing Document Category'
    PurchasingDocumentCategory : String(1);
    purchasOrderType : String(21);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Control indicator'
    @sap.quickinfo : 'Control indicator for purchasing document type'
    Bsakz : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Deletion indicator'
    @sap.quickinfo : 'Deletion indicator in purchasing document'
    Loekz : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Status'
    @sap.quickinfo : 'Status of Purchasing Document'
    Statu : String(1);
    @sap.display.format : 'Date'
    @sap.label : 'Created on'
    @sap.quickinfo : 'Date on which the record was created'
    Aedat : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Created by'
    @sap.quickinfo : 'Name of Person who Created the Object'
    Ernam : String(12);
    to_POItem : Composition of many Z_Purchaseitem {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Purchase Item'
  entity Z_Purchaseitem {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Document'
    @sap.quickinfo : 'Purchasing Document Number'
    key PurchasingDocumentNumber : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Item'
    @sap.quickinfo : 'Item Number of Purchasing Document'
    key ItemNumberofPurchasingDocument : String(5) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Deletion indicator'
    @sap.quickinfo : 'Deletion indicator in purchasing document'
    Loekz : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'RFQ status'
    RFQstatus : String(1);
    @sap.display.format : 'Date'
    @sap.label : 'Last Changed on'
    @sap.quickinfo : 'Purchasing Document Item Change Date'
    Aedat : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    MaterialNumber : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material number'
    Ematn : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Company Code'
    CompanyCode : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Plant'
    Plant : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Storage location'
    StorageLocation : String(4);
    @sap.label : 'Net Order Price'
    @sap.quickinfo : 'Net Price in Purchasing Document (in Document Currency)'
    Netprice : Decimal(12, 3);
    Taxamount : Double;
    @sap.label : 'Net Order Value'
    @sap.quickinfo : 'Net Order Value in PO Currency'
    NetOdrerValue : Decimal(14, 3);
    DisCountedNetOdrer : Double;
    DisCountedNetRound : Integer;
    to_POHdr : Composition of Z_Purchaseheader {  };
  };
};

