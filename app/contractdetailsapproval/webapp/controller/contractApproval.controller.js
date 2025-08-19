sap.ui.define([
    "sap/ui/core/mvc/Controller",
    'com/ingenx/contractapproval/contractdetailsapproval/utils/HelperFunction',
    "sap/ui/Device"
], (BaseController, HelperFunction, Device) => {
    "use strict";

    return BaseController.extend("com.ingenx.contractapproval.contractdetailsapproval.controller.contractApproval", {
        onInit: async function () {
            await this.onSoldToParty();
            this._checkDeviceType();
        },

        _checkDeviceType: function () {

            if (Device.system.phone) {
                this._showMobileListView();
            }
        },

        onSoldToParty: async function () {
            try {
                let customerValue = "1100000003"
                let oData = await HelperFunction._getSingleEntityDataWithParam(
                    this,
                    "getContractByCustomer",
                    "SoldToParty",
                    customerValue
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
                aFilters.push(new sap.ui.model.Filter("Vbeln", sap.ui.model.FilterOperator.Contains, sQuery));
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
            let sVbeln = oDataObj.Vbeln;
            let sMaterial = oDataObj.Material;
            let sRedelivery = oDataObj.Redelivery_Point;

            let oData = await HelperFunction._getSingleEntityDataWithParam(
                this,
                "getContractDetail",
                {
                    Vbeln: sVbeln,
                    Material: sMaterial,
                    Redelivery_Point: sRedelivery
                }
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

        createNomination: function () {

            sap.m.MessageToast.show("Contract approved successfully!");
        },

        Onsimulate: function () {

            sap.m.MessageToast.show("Contract rejected!");
        }
    });
});