# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_PaymentGatewayMapping;

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_paymentGatewayInterface is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayMapping or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayMapping.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayMapping;
        $jci_PaymentGatewayMapping = True;
    }

    method initFields_PaymentGatewayMapping() {
        self;
    }
    method jinit_PaymentGatewayMapping_1($paymentGatewayInterface is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayMapping();
        $!jf_paymentGatewayInterface = $paymentGatewayInterface;
        self;
    }
    method toHashMap_0() {
        return $!jf_paymentGatewayInterface.toHashMap_1(False);
    }
    method toVector_0() {
        return $!jf_paymentGatewayInterface.toVector_1(False);
    }
    method getKey_0() {
        return $!jf_paymentGatewayInterface.getKey_0();
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayMapping', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayMapping);

