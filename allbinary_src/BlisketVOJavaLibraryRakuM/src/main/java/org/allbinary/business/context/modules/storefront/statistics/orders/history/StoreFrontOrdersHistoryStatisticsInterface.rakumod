# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_StoreFrontOrdersHistoryStatisticsInterface;

role org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface does org::allbinary::data::tables::TableMappingInterface {
}

class org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StoreFrontOrdersHistoryStatisticsInterface;
        $jci_StoreFrontOrdersHistoryStatisticsInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface', org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface);
JR.register('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface_jstatics', org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface_jstatics);
#jdeclare: getNumberOfOrders_0 getSubTotal_0 getShippingCost_0 getTaxes_0 getTotal_0

