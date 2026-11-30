# Generated Code Do Not Modify
# package org.allbinary.thirdparty.store
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thirdparty::store::ThirdPartyStore;
my $jci_NoThirdPartyStore;

class org::allbinary::thirdparty::store::NoThirdPartyStore is org::allbinary::thirdparty::store::ThirdPartyStore {

    submethod TWEAK() { $jci_NoThirdPartyStore or org::allbinary::thirdparty::store::NoThirdPartyStore.jclinit; }

    method jclinit() {
        return if $jci_NoThirdPartyStore;
        $jci_NoThirdPartyStore = True;
        org::allbinary::thirdparty::store::ThirdPartyStore.jclinit;
    }

    method initFields_NoThirdPartyStore() {
        self;
    }
    method jinit_NoThirdPartyStore_0() {
        self.jinit_ThirdPartyStore_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.initFields_NoThirdPartyStore();
        self;
    }
    method authorize_1($clientInformationInterface is copy) {
        self.setAuthorized_1(True);
    }
}


JR.register('org::allbinary::thirdparty::store::NoThirdPartyStore', org::allbinary::thirdparty::store::NoThirdPartyStore);

