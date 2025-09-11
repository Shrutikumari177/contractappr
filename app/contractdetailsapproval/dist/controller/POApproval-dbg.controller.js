sap.ui.define([
    "sap/ui/core/mvc/Controller",
    'com/ingenx/contractapproval/contractdetailsapproval/utils/HelperFunction',
    "sap/ui/Device"
], (BaseController, HelperFunction, Device) => {
    "use strict";

    return BaseController.extend("com.ingenx.contractapproval.contractdetailsapproval.controller.POApproval", {
        onInit: async function () {
            await this.fetchPo();
            this._checkDeviceType();
        },



        _checkDeviceType: function () {

            if (Device.system.phone) {
                this._showMobileListView();
            }
        },

        fetchPo: async function () {
            try {
                let oData = await HelperFunction._getSingleEntityData(
                    this,
                    "getPurcahseData",
                );

                console.log('oData', oData);

                if (oData && oData.length) {
                    let newModelForContracts = new sap.ui.model.json.JSONModel({ data: oData });
                    this.getView().setModel(newModelForContracts, "newModelForContracts");
                    this.getView().getModel("newModelForContracts").refresh();
                }
            } catch (error) {
                console.error("Unexpected error:", error.message || error);
                sap.m.MessageBox.error("An unexpected error occurred. Please try again.");
            }
        },

        onContDescLiveChange: function (oEvent) {
            var sQuery = oEvent.getParameter("value");
            var aFilters = [];

            if (sQuery && sQuery.length > 0) {
                aFilters.push(
                    new sap.ui.model.Filter({
                        filters: [
                            new sap.ui.model.Filter("PurchaseOrder", sap.ui.model.FilterOperator.Contains, sQuery),
                            new sap.ui.model.Filter("VendorName", sap.ui.model.FilterOperator.Contains, sQuery)
                        ],
                        and: false
                    })
                );
            }

            this._applyFilterToList("contractAppr_contractList", aFilters);
            this._applyFilterToList("mobileContractList", aFilters);
        },


        _applyFilterToList: function (sListId, aFilters) {
            var oList = this.byId(sListId);
            if (oList) {
                var oBinding = oList.getBinding("items");
                if (oBinding) {
                    oBinding.filter(aFilters);
                }
            }
        },


        onSelectContract: async function (oEvent) {

            try {
                let oSelectedItem = oEvent.getSource();
                let oContext = oSelectedItem.getBindingContext("newModelForContracts");
                let oDataObj = oContext.getObject();

                await this._loadContractDetails(oDataObj);
            } catch (err) {
                console.error("Error in onSelectContract:", err);
                sap.m.MessageBox.error("Could not load contract details.");
            }
        },


        onMobileSelectContract: async function (oEvent) {
            try {
                let oSelectedItem = oEvent.getSource();
                let oContext = oSelectedItem.getBindingContext("newModelForContracts");
                let oDataObj = oContext.getObject();

                await this._loadContractDetails(oDataObj);

                this._showMobileDetailView();
            } catch (err) {
                console.error("Error in onMobileSelectContract:", err);
                sap.m.MessageBox.error("Could not load contract details.");
            }
        },


        _loadContractDetails: async function (oDataObj) {
            let sPurchaseOrder = oDataObj.PurchaseOrder;


            let oData = await HelperFunction._getSingleEntityDataWithParam(
                this,
                "getPOData",
                "PurchasingDocumentNumber",
                sPurchaseOrder
            );
            console.log('oData', oData);

            if (oData) {
                let oDetailModel = new sap.ui.model.json.JSONModel(oData[0]);
                this.getView().setModel(oDetailModel, "contDataModel");
                console.log('test', this.getView().getModel("contDataModel").getData());
            }
        },


        onMobileBackToList: function () {
            this._showMobileListView();
        },

        _showMobileListView: function () {
            this.byId("mobileContractListPanel").setVisible(true);
            this.byId("mobileContractDetailPanel").setVisible(false);
        },

        _showMobileDetailView: function () {
            this.byId("mobileContractListPanel").setVisible(false);
            this.byId("mobileContractDetailPanel").setVisible(true);
        },
        _onApproveReject: function (sStatus) {
            let oModel = this.getOwnerComponent().getModel("approvalModel");
            let sPurchaseOrder = this.getView().getModel("contDataModel").getProperty("/PurchasingDocumentNumber");

            if (!sPurchaseOrder) {
                sap.m.MessageToast.show("No Purchase Order selected");
                return;
            }

            let aApprovals = oModel.getProperty("/approvals") || [];
            let oExisting = aApprovals.find(item => item.PurchasingDocumentNumber === sPurchaseOrder);

            if (oExisting) {
                oExisting.Status = sStatus;
            } else {
                aApprovals.push({ PurchasingDocumentNumber: sPurchaseOrder, Status: sStatus });
            }

            oModel.setProperty("/approvals", aApprovals);

            localStorage.setItem("approvals", JSON.stringify(aApprovals));
            sap.ui.getCore().getEventBus().publish("Approvals", "Updated");

            console.log("Updated Global Approvals:", oModel.getData());
            sap.m.MessageToast.show(`Purchase Order ${sStatus}!`);
        },

        AcceptContract: function () {
            this._onApproveReject("Approved");
        },

        RejectContract: function () {
            this._onApproveReject("Rejected");
        },

        onAccept: function () {
            this._onApproveReject("Approved");
        },

        onReject: function () {
            this._onApproveReject("Rejected");
        }





    });
});