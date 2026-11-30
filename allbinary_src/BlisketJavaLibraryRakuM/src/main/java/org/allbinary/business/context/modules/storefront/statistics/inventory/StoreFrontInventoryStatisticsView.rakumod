# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_StoreFrontInventoryStatisticsView;

class org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_storeFrontInventoryStatisticsInterface is rw = Any;

    submethod TWEAK() { $jci_StoreFrontInventoryStatisticsView or org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontInventoryStatisticsView;
        $jci_StoreFrontInventoryStatisticsView = True;
    }

    method initFields_StoreFrontInventoryStatisticsView() {
        self;
    }
    method jinit_StoreFrontInventoryStatisticsView_1($storeFrontInventoryStatisticsInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontInventoryStatisticsView();
        $!jf_storeFrontInventoryStatisticsInterface = $storeFrontInventoryStatisticsInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = $!jf_storeFrontInventoryStatisticsInterface.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData').getInstance_0().jf_NAME, $hashMap);
        return $node;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView', org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView);

