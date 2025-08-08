namespace fusion.db;
using { Currency } from '@sap/cds/common';

type flag : String(1);


entity  Sections{
    
    key id : UUID @title : 'Section ID';
    name   : String(50) @title : 'Section Name';
    description : String(100) @title : 'Section Description';
}

entity Fushion_Types {

    key  id : UUID @title : 'Fushion Type ID';
    section : Association to Sections ;
    typename :String(16) @title : 'Fushion Type Name';
    description :String(100) @title : 'Fushion Type Description';
    
}
entity Fushion_Items{

    key id : UUID @title : 'Fushion Item ID';
    fushion_type : Association to Fushion_Types ;
    itemname : String(16)@title : ' Item Name';
    brand : String(16)@title : ' Brand';
    size : String(16)@title : ' Size';
    material : String(16)@title : 'Product';
    price : Decimal(10,2)@title : 'Price';
    currency : Currency @title : 'Currency';
    isAvaible : flag @title : 'IsAvailable?';
    
}

view zc_Fashionshop as select from Fushion_Items as fItem{

    fItem.fushion_type.section.id as sectionId,
    fItem.fushion_type.section.name as sectionname,
    fItem.fushion_type.section.description as description,
    fItem.fushion_type.id as fashiontypeid,
    fItem.fushion_type.typename as fashiontypename,
    fItem.fushion_type.description as fashiontypedesc,
    fItem.id as fashionitemid,
    fItem.itemname as fashionname,
    fItem.brand as brand,
    fItem.size as size,
    fItem.price as price,
    fItem.currency as currency,
    fItem.isAvaible as isAvaible,
    concat(fItem.brand, fItem.itemname) as itemdetails : String(32),
    concat(fItem.price, concat(' ',fItem.currency.code) ) as pricedetail : String(22),
    case
        when fItem.price >= 500 then 'Premium'
        when fItem.price >= 100 and fItem.price < 500 then 'Medium'
        else 'low'
    end as pricerange : String(32)  



}where fItem.isAvaible = 'X';


view zc_fashiontype as select from Fushion_Types as fType{
 fType.id as FushionTypeID,
 fType.typename  as FushionTypeName,
 fType.section.name as SectionName,
};
