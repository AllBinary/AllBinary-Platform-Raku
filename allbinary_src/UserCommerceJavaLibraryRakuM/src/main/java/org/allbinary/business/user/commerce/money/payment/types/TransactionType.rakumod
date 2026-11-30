# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransactionType;

class org::allbinary::business::user::commerce::money::payment::types::TransactionType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_TransactionType or org::allbinary::business::user::commerce::money::payment::types::TransactionType.jclinit; }

    method jclinit() {
        return if $jci_TransactionType;
        $jci_TransactionType = True;
    }

    method initFields_TransactionType() {
        self;
    }
    method jinit_TransactionType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_TransactionType();
        $!jf_name = $name;
        self;
    }
    method isEqual_1($transactionType is copy) {
        if ((self.toString_0().compareTo_1($transactionType.toString_0()) == 0)) {
            return True;
        } else {
            return False;
        }
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::TransactionType', org::allbinary::business::user::commerce::money::payment::types::TransactionType);

