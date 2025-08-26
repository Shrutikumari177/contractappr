sap.ui.define([
    "sap/ui/core/UIComponent",
    "com/ingenx/contractapproval/contractdetailsapproval/model/models"
], (UIComponent, models) => {
    "use strict";

    return UIComponent.extend("com.ingenx.contractapproval.contractdetailsapproval.Component", {
        metadata: {
            manifest: "json",
            interfaces: [
                "sap.ui.core.IAsyncContentCreation"
            ]
        },

        init() {
            UIComponent.prototype.init.apply(this, arguments);
            var oApprovalModel =  new sap.ui.model.json.JSONModel({ approvals: [] });

            let saved = localStorage.getItem("approvals");
            if (saved) {
                oApprovalModel.setProperty("/approvals", JSON.parse(saved));
            }

            this.setModel(oApprovalModel, "approvalModel");
            // set the device model
            this.setModel(models.createDeviceModel(), "device");

            // enable routing
            this.getRouter().initialize();
        }
    });
});