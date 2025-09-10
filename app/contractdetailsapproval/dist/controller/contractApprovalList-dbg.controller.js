

sap.ui.define([
    "sap/ui/core/mvc/Controller",
    'com/ingenx/contractapproval/contractdetailsapproval/utils/HelperFunction'

], (BaseController, HelperFunction) => {
    "use strict";

    return BaseController.extend("com.ingenx.contractapproval.contractdetailsapproval.controller.contractApprovalList", {
        onInit: function () {
            let oEventBus = sap.ui.getCore().getEventBus();
            oEventBus.subscribe("Approvals", "Updated", this.getContractData, this);

        },
        onAfterRendering: async function () {

            await this.getContractData();
        },
        getContractData: async function () {
            let oData = await HelperFunction._getSingleEntityData(this, "getAllcontractData");
            console.log('oData', oData);

            let oApprovalModel = this.getOwnerComponent().getModel("approvalModel");
            let aApprovals = oApprovalModel.getProperty("/approvals") || [];

            let enriched = oData.map(contract => {
                let found = aApprovals.find(item => item.Vbeln === contract.Vbeln);
                return {
                    ...contract,
                    Status: found ? found.Status : "Pending"
                };
            });

            let contractModel = new sap.ui.model.json.JSONModel(enriched);
            this.getView().setModel(contractModel, "contractModel");
            console.log("test", this.getView().getModel("contractModel").getData());

        },
       onSelectionContractStatus: function (oEvent) {
    var aSelectedItems = oEvent.getSource().getSelectedItems();
    var aFilters = [];

    aSelectedItems.forEach(function (oItem) {
        switch (oItem.getKey()) {
            case "isApproved":
                aFilters.push(new sap.ui.model.Filter("Status", "EQ", "Approved"));
                break;
            case "isPending":
                aFilters.push(new sap.ui.model.Filter("Status", "EQ", "Pending"));
                break;
            case "isRejected":
                aFilters.push(new sap.ui.model.Filter("Status", "EQ", "Rejected"));
                break;
        }
    });

    var oTable = this.byId("boxProduct_productTypeTable");
    var oBinding = oTable.getBinding("items");

    if (aFilters.length > 0) {
        var oCombinedFilter = new sap.ui.model.Filter({
            filters: aFilters,
            and: false // OR condition
        });
        oBinding.filter(oCombinedFilter);
    } else {
        oBinding.filter([]); // clear filters if nothing selected
    }
},

        statusFormatter: function (sStatus) {
            switch (sStatus) {
                case "Approved":
                    return "Success";
                case "Rejected":
                    return "Error";
                case "Pending":
                    return "Information";
                default:
                    return "None";
            }
        },




    });
});