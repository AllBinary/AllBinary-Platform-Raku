# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_PermissionItemsEntityInterface;

role org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PermissionItemsEntityInterface;
        $jci_PermissionItemsEntityInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityInterface', org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityInterface);
JR.register('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityInterface_jstatics', org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityInterface_jstatics);
#jdeclare: delete_1 insert_1 update_1

