# Generated Code Do Not Modify
# package views.admin.payment.gateways
use v6.d;
need JR;
need java::lang::Object;
need views::admin::payment::gateway::PaymentGatewayViewAbstract;
my $jci_SelectExistingView;

class views::admin::payment::gateways::SelectExistingView is views::admin::payment::gateway::PaymentGatewayViewAbstract {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_SelectExistingView or views::admin::payment::gateways::SelectExistingView.jclinit; }

    method jclinit() {
        return if $jci_SelectExistingView;
        $jci_SelectExistingView = True;
        views::admin::payment::gateway::PaymentGatewayViewAbstract.jclinit;
    }

    method initFields_SelectExistingView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_SelectExistingView_1($transformInfoInterface is copy) {
        self.jinit_PaymentGatewayViewAbstract_1($transformInfoInterface);
        self.initFields_SelectExistingView();
        self;
    }
    method view_0() {
        {
            my $paymentGatewayEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0();
            my $existingGateways = $paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(self.getPaymentGatewayPrimaryKey_0().getStoreName_0());
            return JR.c('views::admin::payment::gateways::PaymentGatewaysView').new.jinit_PaymentGatewaysView_2(self.getTransformInfoInterface_0(), $existingGateways).view_0();
            CATCH { default {
                my $jcaughtN70982 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70982, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70982;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70982);
                }
            } }
        }
    }
}


JR.register('views::admin::payment::gateways::SelectExistingView', views::admin::payment::gateways::SelectExistingView);

