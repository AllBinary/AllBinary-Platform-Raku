# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Exception;
my $jci_PaymentException;

class org::allbinary::business::user::commerce::money::payment::PaymentException is java::lang::Exception {

    submethod TWEAK() { $jci_PaymentException or org::allbinary::business::user::commerce::money::payment::PaymentException.jclinit; }

    method jclinit() {
        return if $jci_PaymentException;
        $jci_PaymentException = True;
        java::lang::Exception.jclinit;
    }

    method initFields_PaymentException() {
        self;
    }
    method jinit_PaymentException_1($error is copy) {
        self.jinit_Exception_1($error);
        self.initFields_PaymentException();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::PaymentException', org::allbinary::business::user::commerce::money::payment::PaymentException);

