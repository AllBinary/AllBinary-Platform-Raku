# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontOrdersStatisticsData;
my $jsf_StoreFrontOrdersStatisticsData__instance = Any;

class org::allbinary::business::context::modules::storefront::statistics::orders::StoreFrontOrdersStatisticsData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_StoreFrontOrdersStatisticsData or org::allbinary::business::context::modules::storefront::statistics::orders::StoreFrontOrdersStatisticsData.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontOrdersStatisticsData;
        $jci_StoreFrontOrdersStatisticsData = True;
        $jsf_StoreFrontOrdersStatisticsData__instance = JR.c('org::allbinary::business::context::modules::storefront::statistics::orders::StoreFrontOrdersStatisticsData').new.jinit_StoreFrontOrdersStatisticsData_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontOrdersStatisticsData or org::allbinary::business::context::modules::storefront::statistics::orders::StoreFrontOrdersStatisticsData.jclinit; $jsf_StoreFrontOrdersStatisticsData__instance }

    method initFields_StoreFrontOrdersStatisticsData() {
        $!jf_NAME = 'STOREFRONT_ORDERS_STATISTICS_NAME';
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontOrdersStatisticsData or org::allbinary::business::context::modules::storefront::statistics::orders::StoreFrontOrdersStatisticsData.jclinit;
        return $jsf_StoreFrontOrdersStatisticsData__instance;
    }
    method jinit_StoreFrontOrdersStatisticsData_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontOrdersStatisticsData();
        self;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::orders::StoreFrontOrdersStatisticsData', org::allbinary::business::context::modules::storefront::statistics::orders::StoreFrontOrdersStatisticsData);

