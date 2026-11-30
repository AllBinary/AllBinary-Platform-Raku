# Generated Code Do Not Modify
# package views.admin.payment
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_PaymentProcessorComponent;

class views::admin::payment::PaymentProcessorComponent is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentProcessorComponent or views::admin::payment::PaymentProcessorComponent.jclinit; }

    method jclinit() {
        return if $jci_PaymentProcessorComponent;
        $jci_PaymentProcessorComponent = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_PaymentProcessorComponent() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentProcessorComponent_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_PaymentProcessorComponent();
        self;
    }
    method addDomNodeInterfaces_0() {
        my $paymentProcessorInterface = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory').getInstance_0().getInstance_1(self.getTransformInfoInterface_0());
        $paymentProcessorInterface.process_0();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        $httpTransformInfoInterface.getWeblisketSession_0().removeBasket_0();
        self.addDomNodeInterface_1($paymentProcessorInterface);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN69974 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69974, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69974;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69974);
                }
            } }
        }
    }
}


JR.register('views::admin::payment::PaymentProcessorComponent', views::admin::payment::PaymentProcessorComponent);

