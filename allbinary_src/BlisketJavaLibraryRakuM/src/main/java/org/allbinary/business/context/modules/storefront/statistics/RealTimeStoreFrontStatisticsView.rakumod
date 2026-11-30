# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_RealTimeStoreFrontStatisticsView;

class org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatisticsView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_storeFrontStatisticsInterface is rw = Any;
    has $.jf_userRole is rw = Any;

    submethod TWEAK() { $jci_RealTimeStoreFrontStatisticsView or org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatisticsView.jclinit; }

    method jclinit() {
        return if $jci_RealTimeStoreFrontStatisticsView;
        $jci_RealTimeStoreFrontStatisticsView = True;
    }

    method initFields_RealTimeStoreFrontStatisticsView() {
        self;
    }
    method jinit_RealTimeStoreFrontStatisticsView_2($storeFrontStatisticsInterface is copy, $userRole is copy) {
        self.jinit_Object_0();
        self.initFields_RealTimeStoreFrontStatisticsView();
        $!jf_storeFrontStatisticsInterface = $storeFrontStatisticsInterface;
        $!jf_userRole = $userRole;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData').getInstance_0().jf_NAME);
        my $storeFrontAdvertisementsStatisticsInterface = $!jf_storeFrontStatisticsInterface.getAdvertisements_0();
        my $storeFrontAdvertisementsStatisticsDomNodeInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsView').new.jinit_StoreFrontAdvertisementsStatisticsView_1($storeFrontAdvertisementsStatisticsInterface);
        $node.appendChild_1($storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode_1($document));
        my $storeFrontInventoryStatisticsInterface = $!jf_storeFrontStatisticsInterface.getInventory_0();
        my $storeFrontInventoryStatisticsDomNodeInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView').new.jinit_StoreFrontInventoryStatisticsView_1($storeFrontInventoryStatisticsInterface);
        $node.appendChild_1($storeFrontInventoryStatisticsDomNodeInterface.toXmlNode_1($document));
        my $storeFrontOrdersHistoryStatisticsInterface = $!jf_storeFrontStatisticsInterface.getOrders_0();
        my $storeFrontOrdersHistoryStatisticsDomNodeInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsView').new.jinit_StoreFrontOrdersHistoryStatisticsView_1($storeFrontOrdersHistoryStatisticsInterface);
        $node.appendChild_1($storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode_1($document));
        if ((JR.same($!jf_userRole, JR.c('org::allbinary::business::user::role::UserRoleFactory').getInstance_0().jf_ADMINISTRATOR))) {
            my $storeFrontUsersStatisticsInterface = $!jf_storeFrontStatisticsInterface.getUsers_0();
            my $storeFrontUsersStatisticsDomNodeInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsView').new.jinit_StoreFrontUsersStatisticsView_1($storeFrontUsersStatisticsInterface);
            $node.appendChild_1($storeFrontUsersStatisticsDomNodeInterface.toXmlNode_1($document));
        }
        return $node;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatisticsView', org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatisticsView);

