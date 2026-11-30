# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.advertisements
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_StoreFrontAdvertisementsStatisticsView;

class org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_storeFrontAdvertisementsStatisticsInterface is rw = Any;

    submethod TWEAK() { $jci_StoreFrontAdvertisementsStatisticsView or org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsView.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontAdvertisementsStatisticsView;
        $jci_StoreFrontAdvertisementsStatisticsView = True;
    }

    method initFields_StoreFrontAdvertisementsStatisticsView() {
        self;
    }
    method jinit_StoreFrontAdvertisementsStatisticsView_1($storeFrontAdvertisementsStatisticsInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontAdvertisementsStatisticsView();
        $!jf_storeFrontAdvertisementsStatisticsInterface = $storeFrontAdvertisementsStatisticsInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = $!jf_storeFrontAdvertisementsStatisticsInterface.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsData').getInstance_0().jf_NAME, $hashMap);
        return $node;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsView', org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsView);

