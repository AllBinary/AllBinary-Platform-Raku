# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentGatewaysData;
my $jsf_PaymentGatewaysData__NAME = 'PAYMENTGATEWAYS_NAME';

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData is java::lang::Object {

    submethod TWEAK() { $jci_PaymentGatewaysData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewaysData;
        $jci_PaymentGatewaysData = True;
    }
    method jsget_NAME() is rw { $jci_PaymentGatewaysData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData.jclinit; $jsf_PaymentGatewaysData__NAME }

    method initFields_PaymentGatewaysData() {
        self;
    }
    method jinit_PaymentGatewaysData_0() {
        self.jinit_Object_0();
        self.initFields_PaymentGatewaysData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData);

