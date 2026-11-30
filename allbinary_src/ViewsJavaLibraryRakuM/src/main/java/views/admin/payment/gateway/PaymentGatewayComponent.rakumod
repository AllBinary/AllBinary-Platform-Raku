# Generated Code Do Not Modify
# package views.admin.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_PaymentGatewayComponent;

class views::admin::payment::gateway::PaymentGatewayComponent is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;
    has $.jf_paymentGatewayInterface is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayComponent or views::admin::payment::gateway::PaymentGatewayComponent.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayComponent;
        $jci_PaymentGatewayComponent = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_PaymentGatewayComponent() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentGatewayComponent_2($transformInfoInterface is copy, $paymentGatewayInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_PaymentGatewayComponent();
        $!jf_paymentGatewayInterface = $paymentGatewayInterface;
        self;
    }
    method addDomNodeInterfaces_0() {
        my $paymentType = JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil').getInstance_0().get_1($!jf_paymentGatewayInterface.getName_0());
        my $paymentGatewayDomNodeFactoryInterface = $paymentType.getPaymentGatewayDomNodeFactoryInterface_0();
        my $domNodeInterface = $paymentGatewayDomNodeFactoryInterface.getInstance_1($!jf_paymentGatewayInterface);
        self.addDomNodeInterface_1($domNodeInterface);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN70673 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70673, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70673;
            my $error = 'Failed to view payment gateway';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70673);
                }
            } }
        }
    }
}


JR.register('views::admin::payment::gateway::PaymentGatewayComponent', views::admin::payment::gateway::PaymentGatewayComponent);

