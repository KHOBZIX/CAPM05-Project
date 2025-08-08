sap.ui.require(
    [
        'sap/fe/test/JourneyRunner',
        'project1/test/integration/FirstJourney',
		'project1/test/integration/pages/Fushion_ItemsList',
		'project1/test/integration/pages/Fushion_ItemsObjectPage'
    ],
    function(JourneyRunner, opaJourney, Fushion_ItemsList, Fushion_ItemsObjectPage) {
        'use strict';
        var JourneyRunner = new JourneyRunner({
            // start index.html in web folder
            launchUrl: sap.ui.require.toUrl('project1') + '/index.html'
        });

       
        JourneyRunner.run(
            {
                pages: { 
					onTheFushion_ItemsList: Fushion_ItemsList,
					onTheFushion_ItemsObjectPage: Fushion_ItemsObjectPage
                }
            },
            opaJourney.run
        );
    }
);