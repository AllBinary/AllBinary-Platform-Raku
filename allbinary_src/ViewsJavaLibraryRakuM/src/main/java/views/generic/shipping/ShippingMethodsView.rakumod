# Generated Code Do Not Modify
# package views.generic.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_ShippingMethodsView;

class views::generic::shipping::ShippingMethodsView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_shippingMethods is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;

    submethod TWEAK() { $jci_ShippingMethodsView or views::generic::shipping::ShippingMethodsView.jclinit; }

    method jclinit() {
        return if $jci_ShippingMethodsView;
        $jci_ShippingMethodsView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_ShippingMethodsView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ShippingMethodsView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_ShippingMethodsView();
        $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getTransformInfoInterface_0().getStoreName_0());
        $!jf_shippingMethods = JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethods').new.jinit_ShippingMethods_2(self.jf_abeClientInformation, $!jf_storeFrontInterface);
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $shippingMethodsNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsData').jsget_SHIPPINGMETHODSORDERSUMMARIES);
            my $order = self.getWeblisketSession_0().getOrder_0();
            my $basket = self.getWeblisketSession_0().getOrder_0().getBasket_0();
            my $shippingAddressesEntityInterface = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').getInstance_0().getInstance_1(self.getWeblisketSession_0().getUserName_0());
            my $streetAddress = $shippingAddressesEntityInterface.getDefault_0();
            my $shippingVector = $!jf_shippingMethods.get_0();
            my $size = $shippingVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $shippingMethodNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsData').jsget_SHIPPINGMETHODORDERSUMMARY);
                my $shipping = $shippingVector.get_1($index);
                my $shippingView = $shipping;
                $shippingMethodNode.appendChild_1($shippingView.toXmlNode_1($document));
                my $shippingCost = $shipping.getCost_1($order);
                my $subTotal = $basket.getSubTotal_0();
                my $taxRate = JR.c('org::allbinary::business::user::commerce::money::tax::TaxFactory').getInstance_0().getInstance_2(self.jf_abeClientInformation, $!jf_storeFrontInterface).getTaxRate_2($streetAddress, $!jf_storeFrontInterface);
                my $tax = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
                my $total = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
                $total.add_1($shippingCost.toString_0());
                $total.add_1($subTotal.toString_0());
                $tax.add_1($total.toString_0());
                $tax.multiply_1($taxRate);
                $total.add_1($tax.toString_0());
                $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsData').jsget_SHIPPINGCOST, $shippingCost.toString_0()));
                $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsData').jsget_TAXRATE, $taxRate.toString_0()));
                $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsData').jsget_SUBTOTAL, $subTotal.toString_0()));
                $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsData').jsget_TAX, $tax.toString_0()));
                $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsData').jsget_TOTAL, $total.toString_0()));
                $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT, $!jf_shippingMethods.getDefault_0().getName_0()));
                $shippingMethodsNode.appendChild_1($shippingMethodNode);
            }
            }
            return $shippingMethodsNode;
            CATCH { default {
                my $jcaughtN73372 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73372, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73372;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73372);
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
                my $jcaughtN75352 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75352, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75352;
            my $error = 'Failed to view ShippingMethods';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75352);
                }
            } }
        }
    }
}


JR.register('views::generic::shipping::ShippingMethodsView', views::generic::shipping::ShippingMethodsView);

