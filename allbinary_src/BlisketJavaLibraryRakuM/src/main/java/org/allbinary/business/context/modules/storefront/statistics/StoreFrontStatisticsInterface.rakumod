# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontStatisticsInterface;

role org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface {
}

class org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StoreFrontStatisticsInterface;
        $jci_StoreFrontStatisticsInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface', org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface);
JR.register('org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface_jstatics', org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface_jstatics);
#jdeclare: getAdvertisements_0 getUsers_0 getInventory_0 getOrders_0

