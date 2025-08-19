sap.ui.define(["sap/ui/core/Fragment","sap/ui/model/Filter","sap/ui/model/FilterOperator","sap/m/MessageBox"],
    function (Fragment,Filter,FilterOperator,MessageBox) {
   "use strict";
   return {

    // code is using for opening a value help dialog
       _openValueHelpDialog: function (oController, fragmentId, fragmentName) {
           let oView = oController.getView();

           if (!oController[fragmentId]) {
               return Fragment.load({
                   id: oView.getId(),
                   name: fragmentName,
                   controller: oController
               }).then(oDialog => {
                   oController[fragmentId] = oDialog;
                   oView.addDependent(oController[fragmentId]);
                   oController[fragmentId].open();
               }).catch(error => {
                   console.warn("Fragment not Loading", error);
               });
           } else {
               oController[fragmentId].open();
           }
       },

       //set the selected item's value inside input field from value help    
       _valueHelpSelectedValue : function(oEvent,oController,inputId){
        
           let inputValue = oController.byId(inputId)
           let sSelect = oEvent.getParameter("selectedItem")
           let sValue = sSelect.getTitle()
          if(sValue){
            inputValue.setValue(sValue)
            oEvent.getSource().getBinding("items").filter([]);
            return sValue
          }
          else{
            console.warn("Selected Value Not Found!!")
          }
       },

    

    
    _valueHelpLiveSearch: function (oEvent, filterFields, id, oControl) {
        let sValue = oEvent.getParameter("value") || oEvent.getParameter("query") || oEvent.getParameter("newValue");
        let oBinding = oEvent.getSource().getBinding("items");
    
        if (sValue) {
            let aFilters = [];
    
            if (Array.isArray(filterFields)) {
                filterFields.forEach(function (field) {
                    aFilters.push(new sap.ui.model.Filter(field, sap.ui.model.FilterOperator.Contains, sValue));
                });
            } else {
                aFilters.push(new sap.ui.model.Filter(filterFields, sap.ui.model.FilterOperator.Contains, sValue));
            }
    
            let oCombinedFilter = new sap.ui.model.Filter({
                filters: aFilters,
                and: false 
            });
    
            oBinding.filter([oCombinedFilter]);
        } else {
            oBinding.filter([]);
        }
    
        if (id && oControl) {
            let oValueHelp = oControl.getView().byId(id);
            if (oValueHelp) {
                oBinding.attachEventOnce("dataReceived", function () {
                    let aItems = oBinding.getCurrentContexts();
                    oValueHelp.setNoDataText(aItems && aItems.length ? "" : "No Data");
                });
            }
        }
    },
    
    

    _getSingleEntityDataWithParam: async function(oControl, url, paramOrKey, value) {
        let oModel = oControl.getOwnerComponent().getModel();
    
        let keyPredicate = "";
    
        if (typeof paramOrKey === "object") {
            keyPredicate = Object.entries(paramOrKey)
                .map(([key, val]) => `${key}='${val}'`)
                .join(",");
        } else {
            // Single parameter
            keyPredicate = `${paramOrKey}='${value}'`;
        }
    
        const oBindList = oModel.bindList(`/${url}(${keyPredicate})`);
    
        try {
            const oContext = await oBindList.requestContexts(0, Infinity);
            const oData = oContext.map(context => context.getObject());
    
            if (oData.length === 0) {
                sap.m.MessageToast.show("Data Not Found");
            }
    
            return oData;
        } catch (error) {
            console.log(`Error occurred while reading data from the '${url}' entity: `, error);
        }
    },
    
    
  
   
   
    
    
    
    
    
    
    _getSingleEntityData: async function (oControl, url) {
        let oModel = oControl.getOwnerComponent().getModel();
        let oBindList = oModel.bindList(`/${url}`);
        try {
            let oContext = await oBindList.requestContexts(0, Infinity);
            let oData = oContext.map((context) => context.getObject());
            if (oData.length === 0) {
                console.log(`No data found for '${url}'.`);
            }
            return oData;
        } catch (error) {
            console.error(`Error occurred while reading data from the '${url}' entity:`, error);
            return [];
        }
    }
    

   
   
     
   };
});