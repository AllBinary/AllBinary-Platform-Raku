# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_AuthorizationTypeFactory;
my $jsf_AuthorizationTypeFactory__instance = Any;

class org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory is java::lang::Object {
    has $.jf_NONE is rw = Any;
    has $.jf_VOICE is rw = Any;
    has $.jf_RETINAL is rw = Any;
    has $.jf_IMAGE is rw = Any;
    has $.jf_DNA is rw = Any;
    has $.jf_PRINT is rw = Any;
    has $.jf_CHIP is rw = Any;

    submethod TWEAK() { $jci_AuthorizationTypeFactory or org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_AuthorizationTypeFactory;
        $jci_AuthorizationTypeFactory = True;
        $jsf_AuthorizationTypeFactory__instance = JR.c('org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory').new.jinit_AuthorizationTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_AuthorizationTypeFactory or org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory.jclinit; $jsf_AuthorizationTypeFactory__instance }

    method initFields_AuthorizationTypeFactory() {
        $!jf_NONE = JR.c('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType').new.jinit_AuthorizationType_1('None');
        $!jf_VOICE = JR.c('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType').new.jinit_AuthorizationType_1('Voice');
        $!jf_RETINAL = JR.c('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType').new.jinit_AuthorizationType_1('Retinal');
        $!jf_IMAGE = JR.c('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType').new.jinit_AuthorizationType_1('Image');
        $!jf_DNA = JR.c('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType').new.jinit_AuthorizationType_1('DNA');
        $!jf_PRINT = JR.c('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType').new.jinit_AuthorizationType_1('Print');
        $!jf_CHIP = JR.c('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType').new.jinit_AuthorizationType_1('Chip');
        self;
    }

    method jinit_AuthorizationTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_AuthorizationTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_AuthorizationTypeFactory or org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory.jclinit;
        return $jsf_AuthorizationTypeFactory__instance;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory', org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory);

