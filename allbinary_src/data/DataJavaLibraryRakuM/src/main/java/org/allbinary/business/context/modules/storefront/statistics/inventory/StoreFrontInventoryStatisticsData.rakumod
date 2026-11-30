# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontInventoryStatisticsData;
my $jsf_StoreFrontInventoryStatisticsData__instance = Any;

class org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_NUMBEROFITEMS is rw = Any;
    has $.jf_TOTALVALUE is rw = Any;

    submethod TWEAK() { $jci_StoreFrontInventoryStatisticsData or org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontInventoryStatisticsData;
        $jci_StoreFrontInventoryStatisticsData = True;
        $jsf_StoreFrontInventoryStatisticsData__instance = JR.c('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData').new.jinit_StoreFrontInventoryStatisticsData_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontInventoryStatisticsData or org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData.jclinit; $jsf_StoreFrontInventoryStatisticsData__instance }

    method initFields_StoreFrontInventoryStatisticsData() {
        $!jf_NAME = 'STOREFRONT_INVENTORY_STATISTICS_NAME';
        $!jf_NUMBEROFITEMS = 'STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS';
        $!jf_TOTALVALUE = 'STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE';
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontInventoryStatisticsData or org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData.jclinit;
        return $jsf_StoreFrontInventoryStatisticsData__instance;
    }
    method jinit_StoreFrontInventoryStatisticsData_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontInventoryStatisticsData();
        self;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData', org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData);

