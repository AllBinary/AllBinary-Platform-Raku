# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_AuthorizationType;

class org::allbinary::business::user::commerce::money::payment::types::AuthorizationType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_AuthorizationType or org::allbinary::business::user::commerce::money::payment::types::AuthorizationType.jclinit; }

    method jclinit() {
        return if $jci_AuthorizationType;
        $jci_AuthorizationType = True;
    }

    method initFields_AuthorizationType() {
        self;
    }
    method jinit_AuthorizationType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_AuthorizationType();
        $!jf_name = $name;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType', org::allbinary::business::user::commerce::money::payment::types::AuthorizationType);

