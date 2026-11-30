# Generated Code Do Not Modify
# package views.admin.payment.gateways
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_PaymentGatewaysView;

class views::admin::payment::gateways::PaymentGatewaysView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_paymentGatewayVector is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewaysView or views::admin::payment::gateways::PaymentGatewaysView.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewaysView;
        $jci_PaymentGatewaysView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_PaymentGatewaysView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentGatewaysView_2($transformInfoInterface is copy, $gatewayVector is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_PaymentGatewaysView();
        $!jf_paymentGatewayVector = $gatewayVector;
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $storeName = self.getTransformInfoInterface_0().getStoreName_0();
            my $paymentGatewaysNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData').jsget_NAME);
            my $size = $!jf_paymentGatewayVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $paymentType = $!jf_paymentGatewayVector.get_1($index);
                my $hashMap = $paymentType.toHashMap_0();
                $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT, JR.c('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil').getInstance_0().getDefault_1($storeName).getBasicPaymentType_0().getName_0());
                my $paymentGatewayNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), $hashMap);
                $paymentGatewaysNode.appendChild_1($paymentGatewayNode);
            }
            }
            return $paymentGatewaysNode;
            CATCH { default {
                my $jcaughtN71161 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71161, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71161;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71161);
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
                my $jcaughtN72023 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72023, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72023;
            my $error = 'Failed to view payment gateways';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72023);
                }
            } }
        }
    }
}


JR.register('views::admin::payment::gateways::PaymentGatewaysView', views::admin::payment::gateways::PaymentGatewaysView);

