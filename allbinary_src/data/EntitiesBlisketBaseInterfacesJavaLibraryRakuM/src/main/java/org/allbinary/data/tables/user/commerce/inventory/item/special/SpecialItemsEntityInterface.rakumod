# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_SpecialItemsEntityInterface;

role org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SpecialItemsEntityInterface;
        $jci_SpecialItemsEntityInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityInterface', org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityInterface);
JR.register('org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityInterface_jstatics', org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityInterface_jstatics);
#jdeclare: delete_1 insert_1 update_1

