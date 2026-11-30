# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface;
my $jci_RealTimeStoreFrontStatistics;

class org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatistics is java::lang::Object does org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface {
    has $.jf_storeFrontAdvertisementsStatisticsInterface is rw = Any;
    has $.jf_storeFrontUsersStatisticsInterface is rw = Any;
    has $.jf_storeFrontInventoryStatisticsInterface is rw = Any;
    has $.jf_storeFrontOrderHistoryStatisticsInterface is rw = Any;

    submethod TWEAK() { $jci_RealTimeStoreFrontStatistics or org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatistics.jclinit; }

    method jclinit() {
        return if $jci_RealTimeStoreFrontStatistics;
        $jci_RealTimeStoreFrontStatistics = True;
    }

    method initFields_RealTimeStoreFrontStatistics() {
        self;
    }
    method jinit_RealTimeStoreFrontStatistics_1($storeFrontInterface is copy) {
        self.jinit_Object_0();
        self.initFields_RealTimeStoreFrontStatistics();
        $!jf_storeFrontAdvertisementsStatisticsInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatistics').new.jinit_StoreFrontAdvertisementsStatistics_1($storeFrontInterface);
        $!jf_storeFrontUsersStatisticsInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics').new.jinit_StoreFrontUsersStatistics_1($storeFrontInterface);
        $!jf_storeFrontInventoryStatisticsInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics').new.jinit_StoreFrontInventoryStatistics_1($storeFrontInterface);
        $!jf_storeFrontOrderHistoryStatisticsInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics').new.jinit_StoreFrontOrdersHistoryStatistics_1($storeFrontInterface);
        self;
    }
    method getAdvertisements_0() {
        return $!jf_storeFrontAdvertisementsStatisticsInterface;
    }
    method getUsers_0() {
        return $!jf_storeFrontUsersStatisticsInterface;
    }
    method getInventory_0() {
        return $!jf_storeFrontInventoryStatisticsInterface;
    }
    method getOrders_0() {
        return $!jf_storeFrontOrderHistoryStatisticsInterface;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatistics', org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatistics);

