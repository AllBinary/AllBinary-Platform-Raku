# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_StoreFrontView;

class org::allbinary::business::context::modules::storefront::StoreFrontView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;

    submethod TWEAK() { $jci_StoreFrontView or org::allbinary::business::context::modules::storefront::StoreFrontView.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontView;
        $jci_StoreFrontView = True;
    }

    method initFields_StoreFrontView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreFrontView_1($storeFrontInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3((JR.s('Constructing: StoreFrontView for: ') ~ JR.s($storeFrontInterface.getName_0())), self, $commonStrings.jf_GET_INSTANCE);
        }
        $!jf_storeFrontInterface = $storeFrontInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = $!jf_storeFrontInterface.toHashMap_0();
        my $storeFrontData = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0();
        $hashMap.put_2($storeFrontData.jf_CURRENTHOMEHOSTNAME, $!jf_storeFrontInterface.getCurrentHomeHostName_0());
        $hashMap.put_2($storeFrontData.jf_CURRENTHOMEHOSTNAMEPATH, $!jf_storeFrontInterface.getCurrentHomeHostNamePath_0());
        $hashMap.put_2($storeFrontData.jf_CURRENTHOSTNAME, $!jf_storeFrontInterface.getCurrentHostName_0());
        $hashMap.put_2($storeFrontData.jf_CURRENTHOSTNAMEPATH, $!jf_storeFrontInterface.getCurrentHostNamePath_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_NAME, $!jf_storeFrontInterface.getBasketName_0());
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $storeFrontData.jf_NAME, $hashMap);
        return $node;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::StoreFrontView', org::allbinary::business::context::modules::storefront::StoreFrontView);

