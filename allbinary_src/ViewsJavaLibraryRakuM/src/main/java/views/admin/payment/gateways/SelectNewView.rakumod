# Generated Code Do Not Modify
# package views.admin.payment.gateways
use v6.d;
need JR;
need java::lang::Object;
need views::admin::payment::gateway::PaymentGatewayViewAbstract;
my $jci_SelectNewView;

class views::admin::payment::gateways::SelectNewView is views::admin::payment::gateway::PaymentGatewayViewAbstract {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_SelectNewView or views::admin::payment::gateways::SelectNewView.jclinit; }

    method jclinit() {
        return if $jci_SelectNewView;
        $jci_SelectNewView = True;
        views::admin::payment::gateway::PaymentGatewayViewAbstract.jclinit;
    }

    method initFields_SelectNewView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_SelectNewView_1($transformInfoInterface is copy) {
        self.jinit_PaymentGatewayViewAbstract_1($transformInfoInterface);
        self.initFields_SelectNewView();
        self;
    }
    method view_0() {
        {
            my $paymentGatewayEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0();
            my $existingGateways = $paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(self.getPaymentGatewayPrimaryKey_0().getStoreName_0());
            my $allGatewaysLessExisting = JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil').getInstance_0().difference_1($existingGateways);
            return JR.c('views::admin::payment::gateways::PaymentGatewaysView').new.jinit_PaymentGatewaysView_2(self.getTransformInfoInterface_0(), $allGatewaysLessExisting).view_0();
            CATCH { default {
                my $jcaughtN71182 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71182, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71182;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71182);
                }
            } }
        }
    }
}


JR.register('views::admin::payment::gateways::SelectNewView', views::admin::payment::gateways::SelectNewView);

