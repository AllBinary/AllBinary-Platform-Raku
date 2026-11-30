# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::inventory::item::ItemInterface;
my $jci_OrderItemInterface;

role org::allbinary::business::user::commerce::inventory::item::OrderItemInterface does org::allbinary::business::user::commerce::inventory::item::ItemInterface {
}

class org::allbinary::business::user::commerce::inventory::item::OrderItemInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_OrderItemInterface;
        $jci_OrderItemInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::business::user::commerce::inventory::item::OrderItemInterface', org::allbinary::business::user::commerce::inventory::item::OrderItemInterface);
JR.register('org::allbinary::business::user::commerce::inventory::item::OrderItemInterface_jstatics', org::allbinary::business::user::commerce::inventory::item::OrderItemInterface_jstatics);
#jdeclare: setGroup_1 setTax_1 setShippingType_1 setShippingCost_1 setShippingAddress_1 setSpecial_1 getGroup_0 getTax_0 getShippingType_0 getShippingCost_0 getShippingAddress_0 getSpecial_0

