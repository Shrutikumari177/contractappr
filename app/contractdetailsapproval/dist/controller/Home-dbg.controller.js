sap.ui.define([
    "sap/ui/core/mvc/Controller"
], (Controller) => {
    "use strict";

    return Controller.extend("com.ingenx.contractapproval.contractdetailsapproval.controller.Home", {
        onInit() {
        },
        onContractApproval: function () {
                const contractAppr = this.getOwnerComponent().getRouter();
                contractAppr.navTo("RouteContractApproval");
            },
            onContractApprovalList: function () {
                const contractApprList = this.getOwnerComponent().getRouter();
                contractApprList.navTo("RouteContractApprovalList");
            },
            onPOApproval: function () {
                const POapproval = this.getOwnerComponent().getRouter();
                POapproval.navTo("RoutePOApproval");
            },
    });
});