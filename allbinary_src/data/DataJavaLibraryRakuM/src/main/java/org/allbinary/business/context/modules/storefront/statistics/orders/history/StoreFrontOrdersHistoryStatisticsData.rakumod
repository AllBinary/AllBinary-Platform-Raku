# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontOrdersHistoryStatisticsData;
my $jsf_StoreFrontOrdersHistoryStatisticsData__instance = Any;

class org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_NUMBEROFORDERS is rw = Any;
    has $.jf_SUBTOTAL is rw = Any;
    has $.jf_SHIPPINGCOST is rw = Any;
    has $.jf_TAXES is rw = Any;
    has $.jf_TOTAL is rw = Any;

    submethod TWEAK() { $jci_StoreFrontOrdersHistoryStatisticsData or org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontOrdersHistoryStatisticsData;
        $jci_StoreFrontOrdersHistoryStatisticsData = True;
        $jsf_StoreFrontOrdersHistoryStatisticsData__instance = JR.c('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData').new.jinit_StoreFrontOrdersHistoryStatisticsData_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontOrdersHistoryStatisticsData or org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData.jclinit; $jsf_StoreFrontOrdersHistoryStatisticsData__instance }

    method initFields_StoreFrontOrdersHistoryStatisticsData() {
        $!jf_NAME = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME';
        $!jf_NUMBEROFORDERS = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS';
        $!jf_SUBTOTAL = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL';
        $!jf_SHIPPINGCOST = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST';
        $!jf_TAXES = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES';
        $!jf_TOTAL = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL';
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontOrdersHistoryStatisticsData or org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData.jclinit;
        return $jsf_StoreFrontOrdersHistoryStatisticsData__instance;
    }
    method jinit_StoreFrontOrdersHistoryStatisticsData_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontOrdersHistoryStatisticsData();
        self;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData', org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData);

