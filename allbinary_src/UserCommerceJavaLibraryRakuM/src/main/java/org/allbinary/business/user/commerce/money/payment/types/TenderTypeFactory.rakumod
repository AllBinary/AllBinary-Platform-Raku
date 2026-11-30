# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_TenderTypeFactory;
my $jsf_TenderTypeFactory__instance = Any;

class org::allbinary::business::user::commerce::money::payment::types::TenderTypeFactory is java::lang::Object {
    has $.jf_CREDITCARD is rw = Any;
    has $.jf_CHECK is rw = Any;
    has $.jf_ACH is rw = Any;

    submethod TWEAK() { $jci_TenderTypeFactory or org::allbinary::business::user::commerce::money::payment::types::TenderTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_TenderTypeFactory;
        $jci_TenderTypeFactory = True;
        $jsf_TenderTypeFactory__instance = JR.c('org::allbinary::business::user::commerce::money::payment::types::TenderTypeFactory').new.jinit_TenderTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_TenderTypeFactory or org::allbinary::business::user::commerce::money::payment::types::TenderTypeFactory.jclinit; $jsf_TenderTypeFactory__instance }

    method initFields_TenderTypeFactory() {
        $!jf_CREDITCARD = JR.c('org::allbinary::business::user::commerce::money::payment::types::TenderType').new.jinit_TenderType_1('Credit Card');
        $!jf_CHECK = JR.c('org::allbinary::business::user::commerce::money::payment::types::TenderType').new.jinit_TenderType_1('Check');
        $!jf_ACH = JR.c('org::allbinary::business::user::commerce::money::payment::types::TenderType').new.jinit_TenderType_1('Ach');
        self;
    }

    method jinit_TenderTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_TenderTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_TenderTypeFactory or org::allbinary::business::user::commerce::money::payment::types::TenderTypeFactory.jclinit;
        return $jsf_TenderTypeFactory__instance;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::TenderTypeFactory', org::allbinary::business::user::commerce::money::payment::types::TenderTypeFactory);

