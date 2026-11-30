# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LockableFeatureFactory;
my $jsf_LockableFeatureFactory__instance = Any;

class org::allbinary::logic::system::security::licensing::LockableFeatureFactory is java::lang::Object {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_LockableFeatureFactory or org::allbinary::logic::system::security::licensing::LockableFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_LockableFeatureFactory;
        $jci_LockableFeatureFactory = True;
        $jsf_LockableFeatureFactory__instance = JR.c('org::allbinary::logic::system::security::licensing::LockableFeatureFactory').new.jinit_LockableFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_LockableFeatureFactory or org::allbinary::logic::system::security::licensing::LockableFeatureFactory.jclinit; $jsf_LockableFeatureFactory__instance }

    method initFields_LockableFeatureFactory() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_LockableFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_LockableFeatureFactory();
        self;
    }
    method getInstance_0() {
        $jci_LockableFeatureFactory or org::allbinary::logic::system::security::licensing::LockableFeatureFactory.jclinit;
        return $jsf_LockableFeatureFactory__instance;
    }
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LockableFeatureFactory', org::allbinary::logic::system::security::licensing::LockableFeatureFactory);

