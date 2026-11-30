# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.advertisements
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface;
my $jci_StoreFrontAdvertisementsStatistics;

class org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatistics is java::lang::Object does org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface {

    submethod TWEAK() { $jci_StoreFrontAdvertisementsStatistics or org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatistics.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontAdvertisementsStatistics;
        $jci_StoreFrontAdvertisementsStatistics = True;
    }

    method initFields_StoreFrontAdvertisementsStatistics() {
        self;
    }
    method jinit_StoreFrontAdvertisementsStatistics_1($storeFrontInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontAdvertisementsStatistics();
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        return $hashMap;
    }
    method toVector_0() {
        return Any;
    }
    method getKey_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatistics', org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatistics);

