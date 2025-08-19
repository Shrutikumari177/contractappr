/* checksum : ffde700f8ed0ff122bc33a73971e0479 */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.message.scope.supported : 'true'
@sap.supported.formats : 'atom json xlsx'
service GMSNOMINATIONS_SRV {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.content.version : '1'
  entity Nom_DetailSet {
    @sap.unicode : 'false'
    @sap.label : 'DocumentNo'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Vbeln : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Redelivery Point'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Redelivrypoint : String(10) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Valid From'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ValidFrom : Timestamp not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Valid To'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ValidTo : Timestamp not null;
    @sap.unicode : 'false'
    @sap.label : 'Sold To Party'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SoldToParty : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Material'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.unicode : 'false'
    @sap.label : 'DNQ'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DpDnq : Decimal(13, 3) not null;
    @sap.unicode : 'false'
    @sap.label : 'UOM'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Uom : String(5) not null;
    @sap.unicode : 'false'
    @sap.label : 'DNQ'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    RpDnq : Decimal(13, 3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Delivery Point'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryPoint : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Event'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Event : String(100) not null;
    @sap.unicode : 'false'
    @sap.label : 'Created By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Createdby : String(15);
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Created Date'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Createddate : Timestamp;
    @sap.unicode : 'false'
    @sap.label : 'Created Time'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Createdtime : Time;
    @sap.unicode : 'false'
    @sap.label : 'Changed By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Changedby : String(15);
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Change Date'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Changeddate : Timestamp;
    @sap.unicode : 'false'
    @sap.label : 'Change Time'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Changedtime : Time;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SaveBatch {
    @sap.unicode : 'false'
    @sap.label : 'Save Batch'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Save : String(1) not null;
    to_Items : Association to many nomi_SaveSet {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.content.version : '1'
  entity nomi_SaveSet {
    @sap.display.format : 'Date'
    @sap.unicode : 'false'
    @sap.label : 'Gas Day'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Gasday : Date not null;
    @sap.unicode : 'false'
    @sap.label : 'Sales Document'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Vbeln : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Document Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Contracttype : String(1) not null;
    @odata.Type : 'Edm.DateTime'
    @sap.unicode : 'false'
    @sap.label : 'Time Stamp'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Timestamp : DateTime;
    @sap.unicode : 'false'
    @sap.unit : 'Uom1'
    @sap.label : 'DNQ'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Pdnq : Decimal(13, 3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Source'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Source : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Zstat : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Trans system'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Transys : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Item'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ItemNo : String(6);
    @sap.unicode : 'false'
    @sap.label : 'Nom. key item'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    NomItem : String(10);
    @sap.unicode : 'false'
    @sap.label : 'Version'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Versn : String(3);
    @sap.unicode : 'false'
    @sap.label : 'Delivery Point'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryPoint : String(10);
    @sap.unicode : 'false'
    @sap.label : 'Redelivery Point'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    RedelivryPoint : String(20);
    @sap.unicode : 'false'
    @sap.label : 'Customer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Shiptoparty : String(10);
    @sap.unicode : 'false'
    @sap.label : 'Vendor'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Vendor : String(10);
    @sap.unicode : 'false'
    @sap.label : 'Time To'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ValidTo : Time;
    @sap.unicode : 'false'
    @sap.label : 'Time From'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ValidFrom : Time;
    @sap.unicode : 'false'
    @sap.label : 'Material'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40);
    @sap.unicode : 'false'
    @sap.label : 'Nomination key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Nomtk : String(20);
    @sap.unicode : 'false'
    @sap.label : 'Sold-To Party'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Kunnr : String(10);
    @sap.unicode : 'false'
    @sap.label : 'Sales Doc. Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Auart : String(4);
    @sap.unicode : 'false'
    @sap.unit : 'Uom1'
    @sap.label : 'Daily ContractQty'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Ddcq : Decimal(13, 3);
    @sap.unicode : 'false'
    @sap.unit : 'Uom1'
    @sap.label : 'RDCQ'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Rdcq : Decimal(13, 3);
    @sap.unicode : 'false'
    @sap.label : 'Unit of Measure'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    Uom1 : String(3);
    @sap.unicode : 'false'
    @sap.label : 'Event Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Event : String(40);
    @sap.unicode : 'false'
    @sap.unit : 'Uom1'
    @sap.label : 'Approved DNQ'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Adnq : Decimal(13, 3);
    @sap.unicode : 'false'
    @sap.unit : 'Uom1'
    @sap.label : 'RePublish DNQ'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Rpdnq : Decimal(13, 3);
    @sap.unicode : 'false'
    @sap.label : 'Nomination Number'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Znomtk : String(10);
    @sap.unicode : 'false'
    @sap.label : 'Source'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Src : String(3);
    @sap.unicode : 'false'
    @sap.label : 'Long comment'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Remarks : String(255);
    @sap.unicode : 'false'
    @sap.label : 'Nom. Flag'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Flag : String(6);
    @sap.unicode : 'false'
    @sap.label : 'Action'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Action : String(1);
    @sap.unicode : 'false'
    @sap.label : 'Path'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Path : String(20);
    @sap.unicode : 'false'
    @sap.label : 'Customer Group'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustGrp : String(10);
    @sap.unicode : 'false'
    @sap.label : 'Service Profile'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SrvProfile : String(20);
    @sap.unicode : 'false'
    @sap.label : 'Created By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Createdby : String(15);
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Created Date'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Createddate : Timestamp;
    @sap.unicode : 'false'
    @sap.label : 'Created Time'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Createdtime : Time;
    @sap.unicode : 'false'
    @sap.label : 'Changed By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Changedby : String(15);
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Change Date'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Changeddate : Timestamp;
    @sap.unicode : 'false'
    @sap.label : 'Change Time'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Changedtime : Time;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.content.version : '1'
  entity znom_headSet {
    @sap.unicode : 'false'
    @sap.label : 'Sales Document'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Vbeln : String(10) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Gas Day'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Gasday : Timestamp;
    nomi_toitem : Association to many nomi_SaveSet {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Contract Clause Code Projection'
  entity xGMSxCONTRACT_CLV {
    @sap.display.format : 'UpperCase'
    @sap.label : 'DocumentNo'
    @sap.quickinfo : 'Document Number'
    key Vbeln : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Sales Document Item'
    key Item_No : String(6) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Parameter'
    key Clause_Code : String(20) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Valid From'
    key Valid_From : Date not null;
    @sap.display.format : 'Date'
    @sap.label : 'Valid To'
    key Valid_To : Date not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Version'
    key Versn : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Document Type'
    ContractType : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Parameter Desc'
    @sap.quickinfo : 'Clause Code Description'
    ClauseDescription : String(50);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Document Type'
    Auart : String(4);
    @sap.label : 'Threshold Perc'
    @sap.quickinfo : 'Threshold Percentage'
    Threshold_P : Decimal(3, 0);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Parameter'
    Thresh_Ref : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Threshold Desc'
    @sap.quickinfo : 'Threshold Description'
    ThreshDescription : String(50);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Remark'
    @sap.quickinfo : 'Remarks'
    Remark : String(50);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Calculated Value'
    Calculated_Value : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Created By'
    Createdby : String(15);
    @sap.display.format : 'Date'
    @sap.label : 'Created Date'
    Createddate : Date;
    @sap.label : 'Created Time'
    Createdtime : Time;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Changed By'
    Changedby : String(15);
    @sap.display.format : 'Date'
    @sap.label : 'Change Date'
    @sap.quickinfo : 'Changed Date'
    Changeddate : Date;
    @sap.label : 'Change Time'
    @sap.quickinfo : 'Changed Time'
    Changedtime : Time;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Create Nomination Data'
  entity xGMSxCREATENOMINATION {
    @sap.display.format : 'UpperCase'
    @sap.label : ''
    @sap.quickinfo : 'Contract No'
    key Vbeln : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Gas Day'
    @sap.quickinfo : 'Gas Day Date'
    key Gasday : Date not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Sales Document Item'
    key Item_no : String(6) not null;
    @sap.display.format : 'NonNegative'
    Versn : String(3);
    @sap.label : 'Name of Supplier'
    CustomerName : String(80);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Nomination key item'
    @sap.quickinfo : 'Nomination Key Item'
    NomItem : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Customer'
    @sap.quickinfo : 'Customer Number'
    ShipToParty : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vendor'
    @sap.quickinfo : 'Account Number of Vendor or Creditor'
    Vendor : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sold-To Party'
    Kunnr : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Delivery Point'
    Delivery_Point : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Redelivery Point'
    @sap.quickinfo : 'Re-Delivery Ponit'
    Redelivery_Point : String(20);
    @sap.label : 'Time To'
    @sap.quickinfo : 'Nomination Time'
    Valid_To : Time;
    @sap.label : ''
    @sap.quickinfo : 'Time From'
    Valid_From : Time;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Status'
    Zstat : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    Material : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination key'
    @sap.quickinfo : 'Nomination (technical) Key'
    Nomtk : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Document Type'
    Auart : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Transport system'
    Transys : String(10);
    @sap.unit : 'UOM'
    @sap.label : 'Daily ContractQty'
    @sap.quickinfo : 'DCQ'
    Ddcq : Decimal(13, 3);
    @sap.unit : 'UOM'
    @sap.label : ''
    @sap.quickinfo : 'RDCQ'
    Rdcq : Decimal(13, 3);
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'Unit of Measurement'
    @sap.semantics : 'unit-of-measure'
    UOM : String(3);
    @sap.unit : 'UOM'
    @sap.label : 'DNQ'
    @sap.quickinfo : 'daily nomination Quantity'
    Pdnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Event Type'
    @sap.quickinfo : 'Nomination Event'
    Event : String(40);
    @sap.unit : 'UOM'
    @sap.label : 'Approved DNQ'
    Adnq : Decimal(13, 3);
    @sap.unit : 'UOM'
    @sap.label : 'RePublish DNQ'
    @sap.quickinfo : 'Re-Publish DNQ'
    Rpdnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination Number'
    Znomtk : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Source'
    Src : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Long comment'
    @sap.quickinfo : 'iSeries: Long comment of a table, view or table field'
    Remarks : String(255);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination Flag'
    @sap.quickinfo : 'flag for customer nomination'
    Flag : String(6);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Action'
    Action : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Path'
    Path : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Source'
    Source : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Customer Group'
    CustGrp : String(10);
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Short Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Short Form (YYYYMMDDhhmmss)'
    Timestamp : DateTime;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Profile'
    SrvProfile : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Document Type'
    Contracttype : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'DocumentNo'
    @sap.quickinfo : 'Document Number'
    CorrespondingDocNo : String(10);
    to_clausecode : Association to many xGMSxCONTRACT_CLV {  };
    to_GtaNomdata : Association to many ZGTA_NOMDATA {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Fetch Custumer and Supplier'
  entity xGMSxFETCHCUSTSUP {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sold-To Party'
    key SoldToParty : String(10) not null;
    @sap.label : 'Name of Customer'
    CustomerName : String(80);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Fetch Monthly Qty'
  entity xGMSxFETCHMONTHLYQTY {
    @sap.display.format : 'UpperCase'
    @sap.label : 'DocumentNo'
    @sap.quickinfo : 'Document Number'
    key Vbeln : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Sales Document Item'
    key Item : String(6) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    key Material : String(40) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Customer'
    @sap.quickinfo : 'Customer No'
    key Customer : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Valid From'
    key Start_Date : Date not null;
    @sap.display.format : 'Date'
    @sap.label : 'Valid To'
    key End_Date : Date not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Version'
    key Versn : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Document Type'
    Contracttype : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Document Type'
    Auart : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'UOM'
    @sap.quickinfo : 'Unit of Measurment'
    UOM : String(5);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Plant'
    @sap.quickinfo : 'Create Contract MCQ Plant'
    Plant : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Profile'
    ServiceProfile : String(40);
    @sap.label : 'ACQ'
    @sap.quickinfo : 'Create Contract ACQ'
    Acq : Integer;
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Jan : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Feb : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Mar : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Apr : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    May : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Jun : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Jul : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Aug : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Sep : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Oct : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Nov : Decimal(13, 3);
    @sap.label : 'Monthly QTY'
    @sap.quickinfo : 'Monthly Quantity'
    Dece : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Created By'
    Createdby : String(15);
    @sap.display.format : 'Date'
    @sap.label : 'Created Date'
    Createddate : Date;
    @sap.label : 'Created Time'
    Createdtime : Time;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Changed By'
    Changedby : String(15);
    @sap.display.format : 'Date'
    @sap.label : 'Change Date'
    @sap.quickinfo : 'Changed Date'
    Changeddate : Date;
    @sap.label : 'Change Time'
    @sap.quickinfo : 'Changed Time'
    Changedtime : Time;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Fetch Nomination'
  entity xGMSxFETCHNOMINATION {
    @sap.display.format : 'UpperCase'
    @sap.label : 'DocumentNo'
    @sap.quickinfo : 'Document Number'
    key Vbeln : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Sales Document Item'
    key Item : String(6) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Version'
    key Versn : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Delivery Point'
    key Delivery_Point : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Redelivery Point'
    key Redelivery_Point : String(10) not null;
    key Material : String(40) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Delivery DCQ'
    key Delivery_Dcq : String(30) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'ReDelivery DCQ'
    @sap.quickinfo : 'Redelivery DCQ'
    key Redelivery_Dcq : String(30) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Valid From'
    key Valid_From_DCQ : Date not null;
    @sap.display.format : 'Date'
    @sap.label : 'Valid To'
    key Valid_To_DCQ : Date not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Parameter'
    key Clause_Code : String(20) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Profile'
    Profile : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Contract Descr'
    @sap.quickinfo : 'Sales Contract Description'
    Contract_Description : String(20);
    @sap.label : 'Target Quantity UoM'
    @sap.semantics : 'unit-of-measure'
    UOM : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Document Type'
    Auart : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Supplier'
    Partner : String(10);
    @sap.display.format : 'Date'
    @sap.label : 'Validity Start'
    @sap.quickinfo : 'Start of Validity Period'
    Valid_From_Cont : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Validity End'
    @sap.quickinfo : 'End of Validity Period'
    Valid_To_Cont : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Calculated Value'
    Calculated_Value : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Document Type'
    Contracttype : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sold-To Party'
    SoldToParty : String(10);
    Type : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'DocumentNo'
    @sap.quickinfo : 'Document Number'
    CorrespondingDocNo : String(10);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Fetch Purchase Vendor and Name'
  entity xGMSxFetchPurcVendor {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Supplier'
    key Vendor : String(10) not null;
    @sap.label : 'Name of Supplier'
    VendorName : String(80);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Past nom for new nomdata table'
  entity xGMSxnewpast_nom {
    @sap.display.format : 'UpperCase'
    @sap.label : ''
    @sap.quickinfo : 'Contract No'
    key Vbeln : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Gas Day'
    @sap.quickinfo : 'Gas Day Date'
    key Gasday : Date not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Sales Document Item'
    key Item_no : String(6) not null;
    @sap.display.format : 'NonNegative'
    Versn : String(3);
    @sap.unit : 'UOM'
    @sap.label : 'Approved DNQ'
    Adnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination key'
    @sap.quickinfo : 'Nomination (technical) Key'
    Nomtk : String(20);
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'Unit of Measurement'
    @sap.semantics : 'unit-of-measure'
    UOM : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Event Type'
    @sap.quickinfo : 'Nomination Event'
    Event : String(40);
    @sap.display.format : 'UpperCase'
    @sap.text : 'Material_Description'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    Material : String(40);
    @sap.label : 'Material description'
    Material_Description : String(40);
    @sap.unit : 'UOM'
    @sap.label : 'RePublish DNQ'
    @sap.quickinfo : 'Re-Publish DNQ'
    Rpdnq : Decimal(13, 3);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'FETCH FOR NOM DETAIL API'
  entity xGMSxNOMDETAILS {
    @sap.display.format : 'UpperCase'
    @sap.label : 'DocumentNo'
    @sap.quickinfo : 'Document Number'
    key Vbeln : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Redelivery Point'
    key Redelivery_Point : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Valid From'
    key Valid_From : Date not null;
    @sap.display.format : 'Date'
    @sap.label : 'Valid To'
    key Valid_To : Date not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sold To Party'
    SoldToParty : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    Material : String(40);
    @sap.label : 'DNQ'
    @sap.quickinfo : 'daily nomination Quantity'
    DpDnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'UOM'
    @sap.quickinfo : 'Unit of Measurment'
    UOM : String(5);
    @sap.label : 'DNQ'
    @sap.quickinfo : 'daily nomination Quantity'
    RpDnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Delivery Point'
    Delivery_Point : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Event'
    @sap.quickinfo : 'Capasity Release Event'
    Event : String(100);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Created By'
    Createdby : String(15);
    @sap.display.format : 'Date'
    @sap.label : 'Created Date'
    Createddate : Date;
    @sap.label : 'Created Time'
    Createdtime : Time;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Changed By'
    Changedby : String(15);
    @sap.display.format : 'Date'
    @sap.label : 'Change Date'
    @sap.quickinfo : 'Changed Date'
    Changeddate : Date;
    @sap.label : 'Change Time'
    @sap.quickinfo : 'Changed Time'
    Changedtime : Time;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Fetch data for plant maintain'
  entity xGMSxPLANTMAINTAIN {
    @sap.display.format : 'UpperCase'
    @sap.label : ''
    @sap.quickinfo : 'Contract No'
    key vbeln : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Gas Day'
    @sap.quickinfo : 'Gas Day Date'
    key gasday : Date not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Sales Document Item'
    key item_no : String(6) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Event Type'
    @sap.quickinfo : 'Nomination Event'
    key event : String(40) not null;
    @sap.display.format : 'NonNegative'
    Versn : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    material : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Delivery Point'
    Delivery_Point : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Redelivery Point'
    Redelivery_Point : String(10);
    @sap.unit : 'Uom1'
    @sap.label : 'Approved DNQ'
    adnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Customer'
    @sap.quickinfo : 'Customer Number'
    Shiptoparty : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vendor'
    @sap.quickinfo : 'Account Number of Vendor or Creditor'
    Vendor : String(10);
    @sap.label : 'Time To'
    @sap.quickinfo : 'Nomination Time'
    ValidTo : Time;
    @sap.label : ''
    @sap.quickinfo : 'Time From'
    ValidFrom : Time;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Status'
    Zstat : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination key'
    @sap.quickinfo : 'Nomination (technical) Key'
    Nomtk : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sold-To Party'
    Kunnr : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Document Type'
    Auart : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Transport system'
    Transys : String(10);
    @sap.unit : 'Uom1'
    @sap.label : 'Daily ContractQty'
    @sap.quickinfo : 'DCQ'
    Ddcq : Decimal(13, 3);
    @sap.unit : 'Uom1'
    @sap.label : ''
    @sap.quickinfo : 'RDCQ'
    Rdcq : Decimal(13, 3);
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'Unit of Measurement'
    @sap.semantics : 'unit-of-measure'
    Uom1 : String(3);
    @sap.unit : 'Uom1'
    @sap.label : 'DNQ'
    @sap.quickinfo : 'daily nomination Quantity'
    Pdnq : Decimal(13, 3);
    @sap.unit : 'Uom1'
    @sap.label : 'RePublish DNQ'
    @sap.quickinfo : 'Re-Publish DNQ'
    Rpdnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination Number'
    Znomtk : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Source'
    Src : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Long comment'
    @sap.quickinfo : 'iSeries: Long comment of a table, view or table field'
    Remarks : String(255);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination Flag'
    @sap.quickinfo : 'flag for customer nomination'
    Flag : String(6);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Action'
    Action : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Path'
    Path : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Source'
    Source : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Customer Group'
    CustGrp : String(10);
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Short Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Short Form (YYYYMMDDhhmmss)'
    Timestamp : DateTime;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Profile'
    SrvProfile : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Document Type'
    Contracttype : String(1);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'CDS for Service profile'
  entity xGMSxSERVPROFILE {
    @sap.display.format : 'UpperCase'
    @sap.label : 'DocumentNo'
    @sap.quickinfo : 'Document Number'
    key Vbeln : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Sales Document Item'
    key ItemNo : String(6) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Parameter'
    key ServiceParam : String(20) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Version'
    key Versn : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Profile'
    ServProfile : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Parameter Type'
    ParamType : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Parameter Value'
    @sap.quickinfo : 'Service Parameter Value'
    ParamValue : String(50);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Created By'
    Createdby : String(15);
    @sap.display.format : 'Date'
    @sap.label : 'Change Date'
    @sap.quickinfo : 'Changed Date'
    Createddate : Date;
    @sap.label : 'Created Time'
    Createdtime : Time;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Changed By'
    Changedby : String(15);
    @sap.display.format : 'Date'
    @sap.label : 'Change Date'
    @sap.quickinfo : 'Changed Date'
    Changeddate : Date;
    @sap.label : 'Change Time'
    @sap.quickinfo : 'Changed Time'
    Changedtime : Time;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.searchable : 'true'
  @sap.content.version : '1'
  @sap.label : 'Business Area'
  entity I_BusinessAreaStdVH {
    @sap.display.format : 'UpperCase'
    @sap.text : 'BusinessArea_Text'
    @sap.label : 'Business Area'
    key BusinessArea : String(4) not null;
    @sap.label : 'BA Description'
    @sap.quickinfo : 'Business Area Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BusinessArea_Text : String(30);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.searchable : 'true'
  @sap.content.version : '1'
  @sap.label : 'Company Code'
  entity I_CompanyCodeStdVH {
    @sap.display.format : 'UpperCase'
    @sap.text : 'CompanyCodeName'
    @sap.label : 'Company Code'
    key CompanyCode : String(4) not null;
    @sap.label : 'Company Name'
    @sap.quickinfo : 'Name of Company Code or Company'
    CompanyCodeName : String(25);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.searchable : 'true'
  @sap.content.version : '1'
  @sap.label : 'Controlling Area'
  entity I_ControllingAreaStdVH {
    @sap.display.format : 'UpperCase'
    @sap.text : 'ControllingAreaName'
    @sap.label : 'Controlling Area'
    key ControllingArea : String(4) not null;
    @sap.label : 'Controlling Area Name'
    ControllingAreaName : String(25);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Credit Control Area'
  entity I_CreditControlAreaStdVH {
    @sap.display.format : 'UpperCase'
    @sap.text : 'CreditControlArea_Text'
    @sap.label : 'Credit Control Area'
    key CreditControlArea : String(4) not null;
    @sap.label : 'Description'
    @sap.quickinfo : 'Description of the credit control area'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreditControlArea_Text : String(35);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.searchable : 'true'
  @sap.content.version : '1'
  @sap.label : 'Value Help for Customer'
  entity I_Customer_VH {
    @sap.display.format : 'UpperCase'
    @sap.text : 'CustomerName'
    @sap.label : 'Customer'
    @sap.quickinfo : 'Customer Number'
    key Customer : String(10) not null;
    @sap.label : 'Name 1'
    OrganizationBPName1 : String(35);
    @sap.label : 'Name 2'
    OrganizationBPName2 : String(35);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Country'
    @sap.quickinfo : 'Country Key'
    Country : String(3);
    @sap.label : 'City'
    CityName : String(35);
    @sap.label : 'Street'
    @sap.quickinfo : 'Street and House Number'
    StreetName : String(35);
    @sap.label : 'Customer Name'
    @sap.quickinfo : 'Name of Customer'
    CustomerName : String(80);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Account group'
    @sap.quickinfo : 'Customer Account Group'
    CustomerAccountGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Authorization'
    @sap.quickinfo : 'Authorization Group'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purpose Complete Flag'
    @sap.quickinfo : 'Business Purpose Completed Flag'
    IsBusinessPurposeCompleted : String(1);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Nomination Data (GTA Specific)'
  entity ZGTA_NOMDATA {
    @sap.display.format : 'UpperCase'
    @sap.label : ''
    @sap.quickinfo : 'Contract No'
    key vbeln : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Gas Day'
    @sap.quickinfo : 'Gas Day Date'
    key gasday : Date not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Sales Document Item'
    key item_no : String(6) not null;
    @sap.display.format : 'NonNegative'
    Versn : String(3);
    @sap.label : 'Name of Supplier'
    CustomerName : String(80);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Nomination key item'
    @sap.quickinfo : 'Nomination Key Item'
    NomItem : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Customer'
    @sap.quickinfo : 'Customer Number'
    shiptoparty : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vendor'
    @sap.quickinfo : 'Account Number of Vendor or Creditor'
    vendor : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sold-To Party'
    kunnr : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Delivery Point'
    DeliveryPoint : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Redelivery Point'
    @sap.quickinfo : 'Re-Delivery Ponit'
    RedelivryPoint : String(20);
    @sap.label : 'Time To'
    @sap.quickinfo : 'Nomination Time'
    ValidTo : Time;
    @sap.label : ''
    @sap.quickinfo : 'Time From'
    ValidFrom : Time;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Status'
    Zstat : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material'
    @sap.quickinfo : 'Material Number'
    Material : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination key'
    @sap.quickinfo : 'Nomination (technical) Key'
    Nomtk : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sales Document Type'
    Auart : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Transport system'
    Transys : String(10);
    @sap.unit : 'Uom1'
    @sap.label : 'Daily ContractQty'
    @sap.quickinfo : 'DCQ'
    Ddcq : Decimal(13, 3);
    @sap.unit : 'Uom1'
    @sap.label : ''
    @sap.quickinfo : 'RDCQ'
    Rdcq : Decimal(13, 3);
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'Unit of Measurement'
    @sap.semantics : 'unit-of-measure'
    Uom1 : String(3);
    @sap.unit : 'Uom1'
    @sap.label : 'DNQ'
    @sap.quickinfo : 'daily nomination Quantity'
    Pdnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Event Type'
    @sap.quickinfo : 'Nomination Event'
    Event : String(40);
    @sap.unit : 'Uom1'
    @sap.label : 'Approved DNQ'
    Adnq : Decimal(13, 3);
    @sap.unit : 'Uom1'
    @sap.label : 'RePublish DNQ'
    @sap.quickinfo : 'Re-Publish DNQ'
    Rpdnq : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination Number'
    Znomtk : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Source'
    Src : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Long comment'
    @sap.quickinfo : 'iSeries: Long comment of a table, view or table field'
    Remarks : String(255);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nomination Flag'
    @sap.quickinfo : 'flag for customer nomination'
    Flag : String(6);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Action'
    Action : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Path'
    Path : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Source'
    Source : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Customer Group'
    CustGrp : String(10);
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Short Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Short Form (YYYYMMDDhhmmss)'
    Timestamp : DateTime;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Profile'
    SrvProfile : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Document Type'
    Contracttype : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'DocumentNo'
    @sap.quickinfo : 'Document Number'
    CorrespondingDocNo : String(10);
  };
};

