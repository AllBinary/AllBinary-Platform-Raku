# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_StoreFrontOrdersHistoryStatisticsView;

class org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_storeFrontOrdersHistoryStatisticsInterface is rw = Any;

    submethod TWEAK() { $jci_StoreFrontOrdersHistoryStatisticsView or org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsView.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontOrdersHistoryStatisticsView;
        $jci_StoreFrontOrdersHistoryStatisticsView = True;
    }

    method initFields_StoreFrontOrdersHistoryStatisticsView() {
        self;
    }
    method jinit_StoreFrontOrdersHistoryStatisticsView_1($storeFrontOrdersHistoryStatisticsInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontOrdersHistoryStatisticsView();
        $!jf_storeFrontOrdersHistoryStatisticsInterface = $storeFrontOrdersHistoryStatisticsInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = $!jf_storeFrontOrdersHistoryStatisticsInterface.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData').getInstance_0().jf_NAME, $hashMap);
        return $node;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsView', org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsView);

