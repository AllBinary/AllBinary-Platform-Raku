# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_CreditCardType;
my $jsf_CreditCardType__MAXLEN = 19;

class org::allbinary::business::user::commerce::money::payment::types::CreditCardType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_CreditCardType or org::allbinary::business::user::commerce::money::payment::types::CreditCardType.jclinit; }

    method jclinit() {
        return if $jci_CreditCardType;
        $jci_CreditCardType = True;
    }
    method jsget_MAXLEN() is rw { $jci_CreditCardType or org::allbinary::business::user::commerce::money::payment::types::CreditCardType.jclinit; $jsf_CreditCardType__MAXLEN }

    method initFields_CreditCardType() {
        self;
    }
    method jinit_CreditCardType_1($cardType is copy) {
        self.jinit_Object_0();
        self.initFields_CreditCardType();
        $!jf_name = $cardType;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::CreditCardType', org::allbinary::business::user::commerce::money::payment::types::CreditCardType);

