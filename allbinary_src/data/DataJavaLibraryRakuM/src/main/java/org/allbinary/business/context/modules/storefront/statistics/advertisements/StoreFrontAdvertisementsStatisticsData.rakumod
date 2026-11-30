# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.advertisements
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontAdvertisementsStatisticsData;
my $jsf_StoreFrontAdvertisementsStatisticsData__instance = Any;

class org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_StoreFrontAdvertisementsStatisticsData or org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsData.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontAdvertisementsStatisticsData;
        $jci_StoreFrontAdvertisementsStatisticsData = True;
        $jsf_StoreFrontAdvertisementsStatisticsData__instance = JR.c('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsData').new.jinit_StoreFrontAdvertisementsStatisticsData_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontAdvertisementsStatisticsData or org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsData.jclinit; $jsf_StoreFrontAdvertisementsStatisticsData__instance }

    method initFields_StoreFrontAdvertisementsStatisticsData() {
        $!jf_NAME = 'STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME';
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontAdvertisementsStatisticsData or org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsData.jclinit;
        return $jsf_StoreFrontAdvertisementsStatisticsData__instance;
    }
    method jinit_StoreFrontAdvertisementsStatisticsData_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontAdvertisementsStatisticsData();
        self;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsData', org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsData);

