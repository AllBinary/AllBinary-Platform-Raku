# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_StoreFrontInventoryStatisticsInterface;

role org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface does org::allbinary::data::tables::TableMappingInterface {
}

class org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StoreFrontInventoryStatisticsInterface;
        $jci_StoreFrontInventoryStatisticsInterface = True;
    }
    
    
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface', org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface);
JR.register('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface_jstatics', org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface_jstatics);
#jdeclare: getNumber_0 getTotal_0

