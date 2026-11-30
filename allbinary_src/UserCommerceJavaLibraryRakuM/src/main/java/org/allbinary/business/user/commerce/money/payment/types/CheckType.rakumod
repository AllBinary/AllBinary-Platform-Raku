# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_CheckType;

class org::allbinary::business::user::commerce::money::payment::types::CheckType is java::lang::Object {
    has $.jf_types is rw = Any;

    submethod TWEAK() { $jci_CheckType or org::allbinary::business::user::commerce::money::payment::types::CheckType.jclinit; }

    method jclinit() {
        return if $jci_CheckType;
        $jci_CheckType = True;
    }

    method initFields_CheckType() {
        $!jf_types = ['Check', 'Money Order', 'Cashiers Check',];
        self;
    }
    method jinit_CheckType_0() {
        self.jinit_Object_0();
        self.initFields_CheckType();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::CheckType', org::allbinary::business::user::commerce::money::payment::types::CheckType);

