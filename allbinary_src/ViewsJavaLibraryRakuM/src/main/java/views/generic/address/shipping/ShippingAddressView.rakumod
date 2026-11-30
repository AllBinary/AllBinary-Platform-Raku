# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_ShippingAddressView;

class views::generic::address::shipping::ShippingAddressView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_streetAddress is rw = Any;

    submethod TWEAK() { $jci_ShippingAddressView or views::generic::address::shipping::ShippingAddressView.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressView;
        $jci_ShippingAddressView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_ShippingAddressView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ShippingAddressView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_ShippingAddressView();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        $!jf_request = $httpTransformInfoInterface.getPageContext_0().getRequest_0();
        self;
    }
    method getRequest_0() {
        return $!jf_request;
    }
    method toXmlNode_1($document is copy) {
        {
            my $formNode = $document.createElement_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_FORM);
            $formNode.appendChild_1($!jf_streetAddress.toXmlNode_1($document));
            return $formNode;
            CATCH { default {
                my $jcaughtN70742 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70742, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70742;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70742);
                }
            } }
        }
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
        self.addDomNodeInterface_1(JR.c('views::generic::address::StatesView').new.jinit_StatesView_0());
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN71206 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71206, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71206;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71206);
                }
            } }
        }
    }
}


JR.register('views::generic::address::shipping::ShippingAddressView', views::generic::address::shipping::ShippingAddressView);

