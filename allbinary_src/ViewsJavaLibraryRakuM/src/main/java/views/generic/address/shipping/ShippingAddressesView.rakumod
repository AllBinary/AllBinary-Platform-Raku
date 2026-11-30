# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_ShippingAddressesView;

class views::generic::address::shipping::ShippingAddressesView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_streetAddressList is rw = Any;

    submethod TWEAK() { $jci_ShippingAddressesView or views::generic::address::shipping::ShippingAddressesView.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressesView;
        $jci_ShippingAddressesView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_ShippingAddressesView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ShippingAddressesView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_ShippingAddressesView();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        $!jf_request = $httpTransformInfoInterface.getPageContext_0().getRequest_0();
        self;
    }
    method getRequest_0() {
        return $!jf_request;
    }
    method toXmlNode_1($document is copy) {
        {
            my $billingAddressesNode = $document.createElement_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_MULTIPLE);
            my $size = $!jf_streetAddressList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $streetAddress = $!jf_streetAddressList.get_1($index);
                $billingAddressesNode.appendChild_1($streetAddress.toXmlNode_1($document));
            }
            }
            $billingAddressesNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NUMBEROFADDRESSES, $!jf_streetAddressList.size_0().toString_0()));
            return $billingAddressesNode;
            CATCH { default {
                my $jcaughtN71250 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71250, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71250;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71250);
                }
            } }
        }
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN71959 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71959, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71959;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71959);
                }
            } }
        }
    }
}


JR.register('views::generic::address::shipping::ShippingAddressesView', views::generic::address::shipping::ShippingAddressesView);

