# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_OrderHistoryEntityInterface;

role org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_OrderHistoryEntityInterface;
        $jci_OrderHistoryEntityInterface = True;
    }
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface', org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface);
JR.register('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface_jstatics', org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface_jstatics);
#jdeclare: insert_2 setStatus_2 setPaymentMethod_2 getStoreOrders_1 getOrders_1 getOrders_3 getOrder_1 update_2

