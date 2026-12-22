sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"rfctest1/test/integration/pages/InputParamsList.gen",
	"rfctest1/test/integration/pages/InputParamsObjectPage.gen"
], function (JourneyRunner, InputParamsListGenerated, InputParamsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('rfctest1') + '/test/flp.html#app-preview',
        pages: {
			onTheInputParamsListGenerated: InputParamsListGenerated,
			onTheInputParamsObjectPageGenerated: InputParamsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

