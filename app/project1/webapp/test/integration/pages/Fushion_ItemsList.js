sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'project1',
            componentId: 'Fushion_ItemsList',
            contextPath: '/Fushion_Items'
        },
        CustomPageDefinitions
    );
});