# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransactionTypeFactory;
my $jsf_TransactionTypeFactory__instance = Any;

class org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory is java::lang::Object {
    has $.jf_SALE is rw = Any;
    has $.jf_CREDIT is rw = Any;
    has $.jf_AUTHORIZATION is rw = Any;
    has $.jf_DELAYEDCAPTURE is rw = Any;
    has $.jf_VOID is rw = Any;
    has $.jf_INQUIRY is rw = Any;

    submethod TWEAK() { $jci_TransactionTypeFactory or org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_TransactionTypeFactory;
        $jci_TransactionTypeFactory = True;
        $jsf_TransactionTypeFactory__instance = JR.c('org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory').new.jinit_TransactionTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_TransactionTypeFactory or org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory.jclinit; $jsf_TransactionTypeFactory__instance }

    method initFields_TransactionTypeFactory() {
        $!jf_SALE = JR.c('org::allbinary::business::user::commerce::money::payment::types::TransactionType').new.jinit_TransactionType_1('Sale');
        $!jf_CREDIT = JR.c('org::allbinary::business::user::commerce::money::payment::types::TransactionType').new.jinit_TransactionType_1('Credit');
        $!jf_AUTHORIZATION = JR.c('org::allbinary::business::user::commerce::money::payment::types::TransactionType').new.jinit_TransactionType_1('Authorization');
        $!jf_DELAYEDCAPTURE = JR.c('org::allbinary::business::user::commerce::money::payment::types::TransactionType').new.jinit_TransactionType_1('Delayed Capture');
        $!jf_VOID = JR.c('org::allbinary::business::user::commerce::money::payment::types::TransactionType').new.jinit_TransactionType_1('Void');
        $!jf_INQUIRY = JR.c('org::allbinary::business::user::commerce::money::payment::types::TransactionType').new.jinit_TransactionType_1('Inquiry');
        self;
    }

    method jinit_TransactionTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransactionTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_TransactionTypeFactory or org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory.jclinit;
        return $jsf_TransactionTypeFactory__instance;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory', org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory);

