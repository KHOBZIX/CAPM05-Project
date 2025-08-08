sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'project1',
            componentId: 'Fushion_ItemsObjectPage',
            contextPath: '/Fushion_Items'
        },
        CustomPageDefinitions
    );
});