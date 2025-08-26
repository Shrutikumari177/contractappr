using GMSNOMINATIONS_SRV from './external/GMSNOMINATIONS_SRV.cds';
using {GMS_CONFIG} from './external/GMS_CONFIG';
service ContractApprovalService {
    
    entity xGMSxFETCHNOMINATION as projection on GMSNOMINATIONS_SRV.xGMSxFETCHNOMINATION
    {        key Vbeln, key Item, key Versn, key Delivery_Point, key Redelivery_Point, key Material, key Delivery_Dcq, key Redelivery_Dcq, key Valid_From_DCQ, key Valid_To_DCQ, key Clause_Code, Profile, Contract_Description, UOM, Auart, Partner, Valid_From_Cont, Valid_To_Cont, Calculated_Value, Contracttype, SoldToParty, Type, CorrespondingDocNo     }    
; 
 entity serviceProfileParametersItems as projection on GMS_CONFIG.serviceProfileParametersItems;
    entity serviceParametersItems as projection on GMS_CONFIG.serviceParametersItems;

    function getContractByCustomer(SoldToParty : String)                                                           returns array of String;
    function getContractDetail(Vbeln : String, Material : String, Redelivery_Point : String)                          returns array of String;
    function getAllcontractData() returns array of String;



}