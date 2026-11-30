# Generated Code Do Not Modify
# package org.allbinary.thirdparty.store
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThirdPartyStoreFactory;
my $jsf_ThirdPartyStoreFactory__instance = Any;

class org::allbinary::thirdparty::store::ThirdPartyStoreFactory is java::lang::Object {

    submethod TWEAK() { $jci_ThirdPartyStoreFactory or org::allbinary::thirdparty::store::ThirdPartyStoreFactory.jclinit; }

    method jclinit() {
        return if $jci_ThirdPartyStoreFactory;
        $jci_ThirdPartyStoreFactory = True;
        $jsf_ThirdPartyStoreFactory__instance = JR.c('org::allbinary::thirdparty::store::NoThirdPartyStore').new.jinit_NoThirdPartyStore_0();
    }
    method jsget_instance() is rw { $jci_ThirdPartyStoreFactory or org::allbinary::thirdparty::store::ThirdPartyStoreFactory.jclinit; $jsf_ThirdPartyStoreFactory__instance }

    method initFields_ThirdPartyStoreFactory() {
        self;
    }
    method getInstance_0() {
        $jci_ThirdPartyStoreFactory or org::allbinary::thirdparty::store::ThirdPartyStoreFactory.jclinit;
        return $jsf_ThirdPartyStoreFactory__instance;
    }
    method jinit_ThirdPartyStoreFactory_0() {
        self.jinit_Object_0();
        self.initFields_ThirdPartyStoreFactory();
        self;
    }
}


JR.register('org::allbinary::thirdparty::store::ThirdPartyStoreFactory', org::allbinary::thirdparty::store::ThirdPartyStoreFactory);

