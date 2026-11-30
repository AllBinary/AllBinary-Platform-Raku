# Generated Code Do Not Modify
# package views.generic.payment
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_PaymentView;

class views::generic::payment::PaymentView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentView or views::generic::payment::PaymentView.jclinit; }

    method jclinit() {
        return if $jci_PaymentView;
        $jci_PaymentView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_PaymentView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_PaymentView();
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $paymentNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_PAYMENT);
            $document.appendChild_1($paymentNode);
            my $paymentVector = JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0().get_1(self.getWeblisketSession_0().getUserName_0());
            my $size = $paymentVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $payment = $paymentVector.get_1($index);
                $paymentNode.appendChild_1($payment.toXmlNode_1($document));
            }
            }
            return $paymentNode;
            CATCH { default {
                my $jcaughtN71586 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71586, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71586;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71586);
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
                my $jcaughtN72296 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72296, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72296;
            my $error = 'Failed to view Payment';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72296);
                }
            } }
        }
    }
}


JR.register('views::generic::payment::PaymentView', views::generic::payment::PaymentView);

