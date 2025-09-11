/* checksum : bec10fe3c440130b1c7d56ed3fe1979e */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.message.scope.supported : 'true'
@sap.supported.formats : 'atom json xlsx'
service ZTRACKTRACE_VALUEHELP_SRV {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'batch gr track'
  entity zbatch_gr {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Order'
    @sap.quickinfo : 'Order Number'
    key Prod : String(12) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Batch'
    @sap.quickinfo : 'Batch Number'
    Batchno : String(10);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Company code'
  entity zcompanycode_value {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Company Code'
    key ComanyCode : String(4) not null;
    @sap.label : 'Company Name'
    @sap.quickinfo : 'Name of Company Code or Company'
    CompanyDescription : String(25);
    @sap.label : 'Language Key'
    spras : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Country Key'
    Country : String(3);
    @sap.label : 'City'
    City : String(25);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'customer valuehelp'
  entity zcustomer_sotrack {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Customer'
    @sap.quickinfo : 'Customer Number'
    key Kunnr : String(10) not null;
    @sap.label : 'Name'
    @sap.quickinfo : 'Name 1'
    Description : String(35);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Dist channel Valehelp'
  entity zdistchannel_sotrack {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Distribution Channel'
    key DistChannel : String(2) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Division valuehelp'
  entity Zdivision_sotrack {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Division'
    key Division : String(2) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Document Type'
  entity Zdoctype_tracktrace {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Doc. Type'
    @sap.quickinfo : 'Purchasing Document Type'
    key DocType : String(4) not null;
    @sap.label : 'Language Key'
    key spras : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purch. Doc. Category'
    @sap.quickinfo : 'Purchasing Document Category'
    key bstyp : String(1) not null;
    @sap.label : 'Doc. Type Descript.'
    @sap.quickinfo : 'Short Description of Purchasing Document Type'
    batxt : String(20);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'material for queqe'
  entity zmaterial {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    key Material : String(40) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material type'
    MaterialType : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material description'
    @sap.quickinfo : 'Material Description in Uppercase for Matchcodes'
    MaterialDesc : String(40);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Material Value Help'
  entity ZMaterial_ValueHelp {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    key Material : String(40) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'value help for plant'
  entity zplant_soTrack {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Storage Location'
    @sap.quickinfo : 'Storage location'
    key StorageLocation : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Plant'
    key Plant : String(4) not null;
    @sap.label : 'Description'
    @sap.quickinfo : 'Description of Storage Location'
    Description : String(16);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Purchase order for track trace'
  entity zpurchaseOrder_Tracktrace {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Document'
    @sap.quickinfo : 'Purchasing Document Number'
    key PurchaseOrder : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    Material : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Plant'
    Plant : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Storage location'
    Storage : String(4);
    @sap.unit : 'Unit'
    @sap.label : 'Order Quantity'
    @sap.quickinfo : 'Purchase Order Quantity'
    PoQuantity : Decimal(13, 3);
    @sap.label : 'Order Unit'
    @sap.quickinfo : 'Purchase Order Unit of Measure'
    @sap.semantics : 'unit-of-measure'
    Unit : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vendor'
    @sap.quickinfo : 'Vendor''s account number'
    Vendor : String(10);
    @sap.display.format : 'Date'
    @sap.label : 'Delivery date'
    @sap.quickinfo : 'Item delivery date'
    DeliveryDate : Date;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Purchase org , Company code'
  entity zpurorgCompanycode {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purch. organization'
    @sap.quickinfo : 'Purchasing organization'
    key PurOrg : String(4) not null;
    @sap.label : 'Description'
    @sap.quickinfo : 'Description of purchasing organization'
    PurOrgText : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Company Code'
    CompanyCode : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'zsalesheaddata tracktrace'
  entity zsalesheaddata_tracktrace {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Order'
    @sap.quickinfo : 'Language key for sales document type'
    key SalesOrderType : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Plant'
    key Plant : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sold To Party'
    @sap.quickinfo : 'Customer Number'
    key Sold_Party : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Organization'
    key Sales_org : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Distribution Channel'
    key Chnl_Dis : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Division'
    key Division : String(2) not null;
    @sap.label : 'Sold To Party Text'
    Sold_Party_Text : String(70);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Partner Function'
    Patnr_Fn : String(2);
    @sap.label : 'Partner Function Text'
    @sap.quickinfo : 'Name'
    Partnr_Fn_Text : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Ship To Party'
    @sap.quickinfo : 'Customer number of business partner'
    Ship_Party : String(10);
    @sap.label : 'Ship To Party Text'
    Ship_Party_Text : String(70);
    @sap.label : 'Sales Organization Text'
    @sap.quickinfo : 'Name'
    Sales_org_Text : String(20);
    @sap.label : 'Distribution Channel Text'
    @sap.quickinfo : 'Name'
    Chnl_Dis_Text : String(20);
    @sap.label : 'Plant'
    @sap.quickinfo : 'Name'
    PlantDesc : String(30);
    @sap.label : 'Division Text'
    @sap.quickinfo : 'Name'
    Division_Text : String(20);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Detail of sales order for so'
  entity zsalesorderdetails_so {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Language key'
    @sap.quickinfo : 'Language key for sales document type'
    key SalesOrderType : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Organization'
    key SalesOrg : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Distribution Channel'
    key DistChannel : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Division'
    key Division : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Document Type'
    key Auart : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Screen sequence grp.'
    @sap.quickinfo : 'Screen sequence group for document header & item'
    Kopgr : String(4);
    @sap.label : 'Name'
    salesorgText : String(20);
    @sap.label : 'Name'
    DistchaText : String(20);
    @sap.label : 'Name'
    DivText : String(20);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'sales order valuehelp'
  entity zsalesorder_trackso {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales document'
    @sap.quickinfo : 'Sales Document'
    key SalesOrder : String(10) not null;
    @sap.label : 'Description'
    @sap.quickinfo : 'Search term for product proposal'
    Description : String(40);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'salesorg valuehelp'
  entity zsalesorg_track {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Organization'
    key SalesOrg : String(4) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'track trace serial'
  entity zserialno_gr {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Order'
    @sap.quickinfo : 'Order Number'
    key aufnr : String(12) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Order'
    @sap.quickinfo : 'Order Number'
    key Prod : String(12) not null;
    @sap.label : 'Object list'
    @sap.quickinfo : 'Object list number'
    obk : Integer64;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Serial Number'
    Serial : String(18);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'supplier pur org comc track trace'
  entity zsupplier_purorg {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vendor'
    @sap.quickinfo : 'Vendor''s account number'
    key Supplier : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purch. organization'
    @sap.quickinfo : 'Purchasing organization'
    key PurchasingOrganization : String(4) not null;
    @sap.label : 'Purch. Org. Name'
    @sap.quickinfo : 'Purchasing Organization Name'
    PurchasingOrganizationName : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Group'
    PurchasingGroup : String(3);
    @sap.label : 'Purchasing Grp Name'
    @sap.quickinfo : 'Purchasing Group Name'
    PurchasingGroupName : String(18);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Company Code'
    CompanyCode : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'uom for track trace'
  entity zuom_tracktrace {
    @sap.label : 'Internal UoM'
    @sap.quickinfo : 'Unit of Measurement'
    @sap.semantics : 'unit-of-measure'
    key UOM : String(3) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'track trace vendor'
  entity zvendor_tracktrace {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vendor'
    @sap.quickinfo : 'Account Number of Vendor or Creditor'
    key VendorNo : String(10) not null;
    @sap.label : 'Name'
    @sap.quickinfo : 'Name 1'
    VendorName : String(35);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Vendor , purchaseOrg , compantcode'
  entity zvendPurgrp {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Group'
    key PurGrp : String(3) not null;
    @sap.label : 'Description p. group'
    @sap.quickinfo : 'Description of purchasing group'
    PurGrpText : String(18);
  };
};

