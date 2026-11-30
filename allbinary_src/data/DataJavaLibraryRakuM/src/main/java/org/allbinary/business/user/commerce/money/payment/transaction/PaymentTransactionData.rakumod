# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.transaction
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentTransactionData;
my $jsf_PaymentTransactionData__NAME = 'PAYMENTTRANSACTION_NAME';

class org::allbinary::business::user::commerce::money::payment::transaction::PaymentTransactionData is java::lang::Object {

    submethod TWEAK() { $jci_PaymentTransactionData or org::allbinary::business::user::commerce::money::payment::transaction::PaymentTransactionData.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionData;
        $jci_PaymentTransactionData = True;
    }
    method jsget_NAME() is rw { $jci_PaymentTransactionData or org::allbinary::business::user::commerce::money::payment::transaction::PaymentTransactionData.jclinit; $jsf_PaymentTransactionData__NAME }

    method initFields_PaymentTransactionData() {
        self;
    }
    method jinit_PaymentTransactionData_0() {
        self.jinit_Object_0();
        self.initFields_PaymentTransactionData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::transaction::PaymentTransactionData', org::allbinary::business::user::commerce::money::payment::transaction::PaymentTransactionData);

