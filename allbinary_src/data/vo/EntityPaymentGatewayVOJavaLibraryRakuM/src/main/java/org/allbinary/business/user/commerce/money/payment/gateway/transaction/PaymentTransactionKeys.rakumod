# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentTransactionKeys;

class org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys is java::lang::Object {
    has $.jf_key is rw = Any;

    submethod TWEAK() { $jci_PaymentTransactionKeys or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionKeys;
        $jci_PaymentTransactionKeys = True;
    }

    method initFields_PaymentTransactionKeys() {
        self;
    }
    method jinit_PaymentTransactionKeys_1($value is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentTransactionKeys();
        $!jf_key = $value;
        self;
    }
    method toString_0() {
        return $!jf_key;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys', org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys);

