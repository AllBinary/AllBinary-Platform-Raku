# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_StoreFrontUsersStatisticsView;

class org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_storeFrontUsersStatisticsInterface is rw = Any;

    submethod TWEAK() { $jci_StoreFrontUsersStatisticsView or org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsView.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontUsersStatisticsView;
        $jci_StoreFrontUsersStatisticsView = True;
    }

    method initFields_StoreFrontUsersStatisticsView() {
        self;
    }
    method jinit_StoreFrontUsersStatisticsView_1($storeFrontUsersStatisticsInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontUsersStatisticsView();
        $!jf_storeFrontUsersStatisticsInterface = $storeFrontUsersStatisticsInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = $!jf_storeFrontUsersStatisticsInterface.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData').getInstance_0().jf_NAME, $hashMap);
        return $node;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsView', org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsView);

