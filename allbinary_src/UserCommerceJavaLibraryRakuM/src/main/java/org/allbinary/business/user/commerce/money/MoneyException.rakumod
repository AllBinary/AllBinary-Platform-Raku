# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Exception;
my $jci_MoneyException;

class org::allbinary::business::user::commerce::money::MoneyException is java::lang::Exception {

    submethod TWEAK() { $jci_MoneyException or org::allbinary::business::user::commerce::money::MoneyException.jclinit; }

    method jclinit() {
        return if $jci_MoneyException;
        $jci_MoneyException = True;
        java::lang::Exception.jclinit;
    }

    method initFields_MoneyException() {
        self;
    }
    method jinit_MoneyException_0() {
        self.jinit_Exception_0();
        self.initFields_MoneyException();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::MoneyException', org::allbinary::business::user::commerce::money::MoneyException);

