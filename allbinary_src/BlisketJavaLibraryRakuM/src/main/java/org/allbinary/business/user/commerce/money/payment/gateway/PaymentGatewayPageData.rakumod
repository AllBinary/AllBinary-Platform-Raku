# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentGatewayPageData;
my $jsf_PaymentGatewayPageData__EXTENSION = '.jsp';
my $jsf_PaymentGatewayPageData__NAME = Any;
my $jsf_PaymentGatewayPageData__FORWARDMAKEPAYMENT = 'MakePayment.jsp';
my $jsf_PaymentGatewayPageData__PAYMENTOPTIONS = Any;
my $jsf_PaymentGatewayPageData__STARTCHECKOUT = Any;

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData is java::lang::Object {
    has $.jf_MAKEPAYMENT is rw = Any;
    has $.jf_CHECKOUT is rw = Any;
    has $.jf_SHIPPING is rw = Any;
    has $.jf_SHIPPINGADDRESS is rw = Any;
    has $.jf_SHIPPINGADDRESSACTION is rw = Any;
    has $.jf_BILLINGADDRESS is rw = Any;
    has $.jf_PAYMENT is rw = Any;
    has $.jf_AUTHORIZE is rw = Any;
    has $.jf_FINISH is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayPageData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayPageData;
        $jci_PaymentGatewayPageData = True;
        $jsf_PaymentGatewayPageData__NAME = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $jsf_PaymentGatewayPageData__PAYMENTOPTIONS = (JR.s('PaymentOptions') ~ JR.s($jsf_PaymentGatewayPageData__EXTENSION));
        $jsf_PaymentGatewayPageData__STARTCHECKOUT = (JR.s('StartCheckout') ~ JR.s($jsf_PaymentGatewayPageData__EXTENSION));
    }
    method jsget_EXTENSION() is rw { $jci_PaymentGatewayPageData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData.jclinit; $jsf_PaymentGatewayPageData__EXTENSION }
    method jsget_NAME() is rw { $jci_PaymentGatewayPageData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData.jclinit; $jsf_PaymentGatewayPageData__NAME }
    method jsget_FORWARDMAKEPAYMENT() is rw { $jci_PaymentGatewayPageData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData.jclinit; $jsf_PaymentGatewayPageData__FORWARDMAKEPAYMENT }
    method jsget_PAYMENTOPTIONS() is rw { $jci_PaymentGatewayPageData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData.jclinit; $jsf_PaymentGatewayPageData__PAYMENTOPTIONS }
    method jsget_STARTCHECKOUT() is rw { $jci_PaymentGatewayPageData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData.jclinit; $jsf_PaymentGatewayPageData__STARTCHECKOUT }

    method initFields_PaymentGatewayPageData() {
        self;
    }
    method jinit_PaymentGatewayPageData_2($location is copy, $paymentMethod is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayPageData();
        my $paymentMethodString = (JR.s($jsf_PaymentGatewayPageData__NAME) ~ JR.s($paymentMethod));
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($location);
        $stringBuffer.append_1('MakePayment');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_MAKEPAYMENT = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($paymentMethodString);
        $stringBuffer.append_1('Checkout');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_CHECKOUT = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($paymentMethodString);
        $stringBuffer.append_1('Shipping');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_SHIPPING = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($paymentMethodString);
        $stringBuffer.append_1('ShippingAddress');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_SHIPPINGADDRESS = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($paymentMethodString);
        $stringBuffer.append_1('ShippingAddressAction');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_SHIPPINGADDRESSACTION = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($paymentMethodString);
        $stringBuffer.append_1('BillingAddress');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_BILLINGADDRESS = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($paymentMethodString);
        $stringBuffer.append_1('Payment');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_PAYMENT = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($paymentMethodString);
        $stringBuffer.append_1('Authorize');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_AUTHORIZE = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($paymentMethodString);
        $stringBuffer.append_1('PaymentFinish');
        $stringBuffer.append_1($jsf_PaymentGatewayPageData__EXTENSION);
        $!jf_FINISH = $stringBuffer.toString_0();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPageData);

