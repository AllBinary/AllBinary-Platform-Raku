# Generated Code Do Not Modify
# package views.admin.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need views::admin::payment::gateway::PaymentGatewayViewAbstract;
my $jci_GatewayView;

class views::admin::payment::gateway::GatewayView is views::admin::payment::gateway::PaymentGatewayViewAbstract {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_GatewayView or views::admin::payment::gateway::GatewayView.jclinit; }

    method jclinit() {
        return if $jci_GatewayView;
        $jci_GatewayView = True;
        views::admin::payment::gateway::PaymentGatewayViewAbstract.jclinit;
    }

    method initFields_GatewayView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GatewayView_1($transformInfoInterface is copy) {
        self.jinit_PaymentGatewayViewAbstract_1($transformInfoInterface);
        self.initFields_GatewayView();
        self;
    }
    method getFormData_1($request is copy) {
        self.views::admin::payment::gateway::PaymentGatewayViewAbstract::getFormData_1($request);
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1(self.getPaymentGatewayPrimaryKey_0().getName_0())) {
            self.getPaymentGatewayPrimaryKey_0().setName_1(self.getWeblisketSession_0().getPaymentMethod_0());
        }
    }
    method view_0() {
        {
            my $paymentGatewayInterface = JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0().getPaymentGatewayInterface_2(self.getPaymentGatewayPrimaryKey_0().getStoreName_0(), JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil').getInstance_0().get_1(self.getPaymentGatewayPrimaryKey_0().getName_0()));
            return JR.c('views::admin::payment::gateway::PaymentGatewayComponent').new.jinit_PaymentGatewayComponent_2(self.getTransformInfoInterface_0(), $paymentGatewayInterface).view_0();
            CATCH { default {
                my $jcaughtN71462 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71462, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71462;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'edit()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71462);
                }
            } }
        }
    }
}


JR.register('views::admin::payment::gateway::GatewayView', views::admin::payment::gateway::GatewayView);

