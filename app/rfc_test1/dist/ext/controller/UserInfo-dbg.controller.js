sap.ui.define(['sap/ui/core/mvc/ControllerExtension',
	 "sap/m/MessageBox"], function (ControllerExtension,MessageBox) {
	'use strict';

	return ControllerExtension.extend('rfctest1.ext.controller.UserInfo', {
		// this section allows to extend lifecycle hooks or hooks provided by Fiori elements
		override: {
			/**
			 * Called when a controller is instantiated and its View controls (if available) are already created.
			 * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
			 * @memberOf rfctest1.ext.controller.UserInfo
			 */
			onInit: function () {
				// you can access the Fiori elements extensionAPI via this.base.getExtensionAPI
				var oModel = this.base.getExtensionAPI().getModel();
			},

			onAfterRendering: function () {
				const user = this._getUserRoles();
			}
		},
		async _getUserRoles() {
			const oDataModel = this.base.getExtensionAPI().getModel();
			let response;
			let oModelBindingContext = oDataModel.bindContext('/getUserRoles(...)');
			await oModelBindingContext.invoke().then(function () {
				response = oModelBindingContext.getBoundContext().getObject();
			}).catch(function (error) {
				// Handle errors 
				MessageBox.show(error.message);

			});
			MessageBox.information(`User Logged is :  "${response.value}" `);
			return response.value || false;
		}
	});
});
