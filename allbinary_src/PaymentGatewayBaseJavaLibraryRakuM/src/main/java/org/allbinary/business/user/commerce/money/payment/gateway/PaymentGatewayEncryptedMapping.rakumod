# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_PaymentGatewayEncryptedMapping;

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_paymentGatewayInterface is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayEncryptedMapping or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayEncryptedMapping;
        $jci_PaymentGatewayEncryptedMapping = True;
    }

    method initFields_PaymentGatewayEncryptedMapping() {
        self;
    }
    method jinit_PaymentGatewayEncryptedMapping_1($paymentGatewayInterface is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayEncryptedMapping();
        $!jf_paymentGatewayInterface = $paymentGatewayInterface;
        self;
    }
    method toHashMap_0() {
        return $!jf_paymentGatewayInterface.toHashMap_1(True);
    }
    method toVector_0() {
        return $!jf_paymentGatewayInterface.toVector_1(True);
    }
    method getKey_0() {
        return $!jf_paymentGatewayInterface.getKey_0();
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping);

