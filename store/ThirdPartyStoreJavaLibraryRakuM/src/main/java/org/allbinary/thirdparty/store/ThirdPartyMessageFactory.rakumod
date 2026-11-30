# Generated Code Do Not Modify
# package org.allbinary.thirdparty.store
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThirdPartyMessageFactory;
my $jsf_ThirdPartyMessageFactory__instance = Any;

class org::allbinary::thirdparty::store::ThirdPartyMessageFactory is java::lang::Object {
    has $.jf_AUTHORIZED is rw = Any;
    has $.jf_NOT_AUTHORIZED is rw = Any;
    has $.jf_LINKAGE_ERROR is rw = Any;

    submethod TWEAK() { $jci_ThirdPartyMessageFactory or org::allbinary::thirdparty::store::ThirdPartyMessageFactory.jclinit; }

    method jclinit() {
        return if $jci_ThirdPartyMessageFactory;
        $jci_ThirdPartyMessageFactory = True;
        $jsf_ThirdPartyMessageFactory__instance = JR.c('org::allbinary::thirdparty::store::ThirdPartyMessageFactory').new.jinit_ThirdPartyMessageFactory_0();
    }
    method jsget_instance() is rw { $jci_ThirdPartyMessageFactory or org::allbinary::thirdparty::store::ThirdPartyMessageFactory.jclinit; $jsf_ThirdPartyMessageFactory__instance }

    method initFields_ThirdPartyMessageFactory() {
        $!jf_AUTHORIZED = 'Authorized';
        $!jf_NOT_AUTHORIZED = 'Not Authorized';
        $!jf_LINKAGE_ERROR = 'Linkage Error';
        self;
    }

    method jinit_ThirdPartyMessageFactory_0() {
        self.jinit_Object_0();
        self.initFields_ThirdPartyMessageFactory();
        self;
    }
    method getInstance_0() {
        $jci_ThirdPartyMessageFactory or org::allbinary::thirdparty::store::ThirdPartyMessageFactory.jclinit;
        return $jsf_ThirdPartyMessageFactory__instance;
    }
}


JR.register('org::allbinary::thirdparty::store::ThirdPartyMessageFactory', org::allbinary::thirdparty::store::ThirdPartyMessageFactory);

