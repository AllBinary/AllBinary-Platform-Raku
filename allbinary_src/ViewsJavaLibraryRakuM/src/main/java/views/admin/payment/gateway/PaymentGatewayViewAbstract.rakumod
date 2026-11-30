# Generated Code Do Not Modify
# package views.admin.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite;
my $jci_PaymentGatewayViewAbstract;

class views::admin::payment::gateway::PaymentGatewayViewAbstract is org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite {
    has $.jf_paymentGatewayPrimaryKey is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayViewAbstract or views::admin::payment::gateway::PaymentGatewayViewAbstract.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayViewAbstract;
        $jci_PaymentGatewayViewAbstract = True;
        org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite.jclinit;
    }

    method initFields_PaymentGatewayViewAbstract() {
        self;
    }
    method jinit_PaymentGatewayViewAbstract_1($transformInfoInterface is copy) {
        self.jinit_TransformInfoHttpComposite_1($transformInfoInterface);
        self.initFields_PaymentGatewayViewAbstract();
        self.getFormData_1(self.getPageContext_0().getRequest_0());
        self;
    }
    method getFormData_1($request is copy) {
        my $storeName = self.getWeblisketSession_0().getStoreName_0();
        my $gatewayName = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0());
        self.setPaymentGatewayPrimaryKey_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey').new.jinit_PaymentGatewayPrimaryKey_2($storeName, $gatewayName));
    }
    method getPaymentGatewayPrimaryKey_0() {
        return $!jf_paymentGatewayPrimaryKey;
    }
    method setPaymentGatewayPrimaryKey_1($paymentGatewayPrimaryKey is copy) {
        $!jf_paymentGatewayPrimaryKey = $paymentGatewayPrimaryKey;
    }
}


JR.register('views::admin::payment::gateway::PaymentGatewayViewAbstract', views::admin::payment::gateway::PaymentGatewayViewAbstract);

