# Generated Code Do Not Modify
# package org.allbinary.thirdparty.store
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThirdPartyStore;

class org::allbinary::thirdparty::store::ThirdPartyStore is java::lang::Object {
    has $.jf_authorized is rw = False;
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_ThirdPartyStore or org::allbinary::thirdparty::store::ThirdPartyStore.jclinit; }

    method jclinit() {
        return if $jci_ThirdPartyStore;
        $jci_ThirdPartyStore = True;
    }

    method initFields_ThirdPartyStore() {
        self;
    }
    method jinit_ThirdPartyStore_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_ThirdPartyStore();
        $!jf_name = $name;
        self;
    }
    method authorize_1($clientInformationInterface is copy) {
    }
    method isAuthorized_0() {
        return $!jf_authorized;
    }
    method setAuthorized_1($authorized is copy) {
        $!jf_authorized = $authorized;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::thirdparty::store::ThirdPartyStore', org::allbinary::thirdparty::store::ThirdPartyStore);

