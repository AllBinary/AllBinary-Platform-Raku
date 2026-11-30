# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_OrderItemsEntityInterface;

role org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_OrderItemsEntityInterface;
        $jci_OrderItemsEntityInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface', org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface);
JR.register('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface_jstatics', org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface_jstatics);
#jdeclare: setStatus_3 isEverythingShipped_1 getBasketReview_1 insert_2 insert_1

