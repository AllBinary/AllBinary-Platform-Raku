# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_CreditCardTypeFactory;
my $jsf_CreditCardTypeFactory__instance = Any;

class org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory is java::lang::Object {
    has $.jf_VISA is rw = Any;
    has $.jf_MASTERCARD is rw = Any;
    has $.jf_DISCOVER is rw = Any;
    has $.jf_AMERICANEXPRESS is rw = Any;

    submethod TWEAK() { $jci_CreditCardTypeFactory or org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_CreditCardTypeFactory;
        $jci_CreditCardTypeFactory = True;
        $jsf_CreditCardTypeFactory__instance = JR.c('org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory').new.jinit_CreditCardTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_CreditCardTypeFactory or org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory.jclinit; $jsf_CreditCardTypeFactory__instance }

    method initFields_CreditCardTypeFactory() {
        $!jf_VISA = JR.c('org::allbinary::business::user::commerce::money::payment::types::CreditCardType').new.jinit_CreditCardType_1('Visa');
        $!jf_MASTERCARD = JR.c('org::allbinary::business::user::commerce::money::payment::types::CreditCardType').new.jinit_CreditCardType_1('MasterCard');
        $!jf_DISCOVER = JR.c('org::allbinary::business::user::commerce::money::payment::types::CreditCardType').new.jinit_CreditCardType_1('Discover');
        $!jf_AMERICANEXPRESS = JR.c('org::allbinary::business::user::commerce::money::payment::types::CreditCardType').new.jinit_CreditCardType_1('AMX');
        self;
    }

    method jinit_CreditCardTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_CreditCardTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_CreditCardTypeFactory or org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory.jclinit;
        return $jsf_CreditCardTypeFactory__instance;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory', org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory);

