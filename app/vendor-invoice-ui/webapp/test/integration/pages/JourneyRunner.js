sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"vendor/invoice/ui/vendorinvoiceui/test/integration/pages/InvoicesList",
	"vendor/invoice/ui/vendorinvoiceui/test/integration/pages/InvoicesObjectPage"
], function (JourneyRunner, InvoicesList, InvoicesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('vendor/invoice/ui/vendorinvoiceui') + '/test/flp.html#app-preview',
        pages: {
			onTheInvoicesList: InvoicesList,
			onTheInvoicesObjectPage: InvoicesObjectPage
        },
        async: true
    });

    return runner;
});

