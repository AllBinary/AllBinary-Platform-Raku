# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontStatisticsData;
my $jsf_StoreFrontStatisticsData__instance = Any;

class org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_StoreFrontStatisticsData or org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontStatisticsData;
        $jci_StoreFrontStatisticsData = True;
        $jsf_StoreFrontStatisticsData__instance = JR.c('org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData').new.jinit_StoreFrontStatisticsData_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontStatisticsData or org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData.jclinit; $jsf_StoreFrontStatisticsData__instance }

    method initFields_StoreFrontStatisticsData() {
        $!jf_NAME = 'STOREFRONT_STATISTICS_NAME';
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontStatisticsData or org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData.jclinit;
        return $jsf_StoreFrontStatisticsData__instance;
    }
    method jinit_StoreFrontStatisticsData_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontStatisticsData();
        self;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData', org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData);

