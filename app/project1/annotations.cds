using Fusion_App_Service as service from '../../srv/fusion_app_srv';
annotate service.Fushion_Items with @(UI.LineItem: [  
    {   Label : 'Section Name',
            Value : fushion_type.section.name},
        {   Label : 'Type',
            Value : fushion_type.typename},
        {   Label : 'Product',
            Value : itemname},
        {   Label : 'Brand',
            Value : brand},
        {   Label : 'Size',
            Value : size},
        {   Label : 'Price',
            Value : price},
        {   Label : 'Currency',
            Value : currency_code},
        {   
            Value : isAvaible},      
  {
    $Type      : 'UI.DataFieldForAction',
    Action     : 'Fusion_App_Service.boostprice',
    Label      : 'Inline Icon Action',
    Inline     : true,
    IconUrl    : 'sap-icon://da',
    Criticality: #Negative
  },
    {
    $Type : 'UI.DataFieldForAction',
    Action: 'Fusion_App_Service.boost2',
    Label : '(Unbound) Toolbar Action'
  },{
    $Type      : 'UI.DataFieldForAction',
    Action     : 'Fusion_App_Service.boost2',
    Label      : 'Inline Action',
    Inline     : true,
    Criticality: #Positive
  },
    {
    $Type : 'UI.DataFieldForAction',
    Action: 'Fusion_App_Service.boost3',
    Label : 'Toolbar Action'
  },
          {
            $Type : 'UI.DataFieldForAction',
            Action : 'Fusion_App_Service.isAvaible',
            Label : 'Inline Trigger 02',
            Inline: true
        },
                  {
            $Type : 'UI.DataFieldForAction',
            Action : 'Fusion_App_Service.sba_action_text',
            Label : 'text line'
        },

],

);

 annotate service.Fushion_Items actions {
   isAvaible @Common.IsActionCritical;
 }
