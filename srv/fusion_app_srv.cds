using {  fusion.db} from '../db/fusion_app';

type inText : {
@UI.MultiLineText : true
@Common.Label:'Zouhair Info !'
  comment: String ;
};

service Fusion_App_Service {

    entity Sections as projection on db.Sections;
    @cds.redirection.target : true
    entity Fushion_Types as projection on db.Fushion_Types;
    entity Fushion_Items as projection on db.Fushion_Items actions {
    action boostprice();
    action isAvaible();
    action sba_action_text(text : inText:comment );
    action boost2();
    action boost3();
    action boost4();
    action boost5();

    };
    entity View_FusionShop as projection on db.zc_Fashionshop;
    entity F4Fusiontypes as projection on db.zc_fashiontype;

}

@odata.draft.enabled
annotate db.Fushion_Items with @(
    UI:{
        // CreateHidden : true,
        // DeleteHidden : false,
        // UpdateHidden : false,
        HeaderInfo  : {
            $Type : 'UI.HeaderInfoType',
            TypeName : 'Online Fashion Store',
            TypeNamePlural : 'Online Fashion Store Created By me',
            Title : {Value :itemname},
            Description : {Value :'Shop Market '}
        },

    SelectionFields  : [
        fushion_type_id,
        itemname,
        brand,
        size,
        price

    ],   

    // LineItem  : [
    //     {   Label : 'Section Name',
    //         Value : fushion_type.section.name},
    //     {   Label : 'Type',
    //         Value : fushion_type.typename},
    //     {   Label : 'Product',
    //         Value : itemname},
    //     {   Label : 'Brand',
    //         Value : brand},
    //     {   Label : 'Size',
    //         Value : size},
    //     {   Label : 'Price',
    //         Value : price},
    //     {   Label : 'Currency',
    //         Value : currency_code},
    //         {    $Type      : 'UI.DataFieldForAction',
    // Action     : 'Fusion_App_Service.boost',
    // Label      : 'Inline Icon Action',
    // Inline     : true,
    // IconUrl    : 'sap-icon://da',
    // Criticality: #Negative}


        
    // ],    

    Facets  : [{
        $Type : 'UI.CollectionFacet',
        ID :'1',
        Label : 'Fashion Type & Section',
        Facets:[{
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#TypeSection'
        }
        ],
        
    },
    {
        $Type : 'UI.CollectionFacet',
        ID:'2',
        Label : 'Fashion Item',
        Facets:[{
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#Itemdetail'
        }
        ],
        
    }  
    
    ],

    FieldGroup#TypeSection  : {
        Data:[

            {
                Value:fushion_type.id
                },
            {
                Value:fushion_type.typename
                },
            {
                Value:fushion_type.description
                },
            {
                Value:fushion_type.section.id
                },
            {
                Value:fushion_type.section.name
                },
            {
                Value:fushion_type.section.description
                }
        ]
        
    },
    FieldGroup#Itemdetail  : {
        Data : [
            {   
                Value : id
            },
            {  
                Value:itemname
            },
            {   
                Value:brand
            },
            { 
                Value:size
            },
            {
            Value    : price,
            },
                        {
            Value    : currency.code
            },


        ],
        
    }

}) ;

annotate db.Fushion_Items with{

fushion_type @(
    title : 'Fashion Type',
    sap.value.list :'fixed-values',
    Common:{
        ValueListWithFixedValues,
        ValueList:{
            CollectionPath: 'F4Fusiontypes',
            Parameters:[
                {
                    $Type:'Common.ValueListParameterInOut',
                    ValueListProperty:'FushionTypeID',
                    LocalDataProperty: fushion_type_id
                },
                {
                    $Type:'Common.ValueListParameterDisplayOnly',
                    ValueListProperty:'FushionTypeName',
                },
                {
                    $Type:'Common.ValueListParameterDisplayOnly',
                    ValueListProperty:'SectionName',
                }
            ]
        }
    }
)

} ;

