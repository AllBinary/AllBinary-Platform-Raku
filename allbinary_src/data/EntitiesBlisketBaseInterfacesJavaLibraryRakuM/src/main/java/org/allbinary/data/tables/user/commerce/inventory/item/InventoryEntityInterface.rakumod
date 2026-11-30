# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_InventoryEntityInterface;

role org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InventoryEntityInterface;
        $jci_InventoryEntityInterface = True;
    }
    
    
    
    
    
    
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface', org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface);
JR.register('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface_jstatics', org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface_jstatics);
#jdeclare: getItem_1 getItems_1 getWeight_1 deleteWhere_2 insert_1 update_1

