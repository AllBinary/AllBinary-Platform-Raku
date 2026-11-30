# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_TenderType;

class org::allbinary::business::user::commerce::money::payment::types::TenderType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_TenderType or org::allbinary::business::user::commerce::money::payment::types::TenderType.jclinit; }

    method jclinit() {
        return if $jci_TenderType;
        $jci_TenderType = True;
    }

    method initFields_TenderType() {
        self;
    }
    method jinit_TenderType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_TenderType();
        $!jf_name = $name;
        self;
    }
    method isEqual_1($tenderType is copy) {
        if ((self.toString_0().compareTo_1($tenderType.toString_0()) == 0)) {
            return True;
        } else {
            return False;
        }
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::TenderType', org::allbinary::business::user::commerce::money::payment::types::TenderType);

