# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LockedResources;
my $jsf_LockedResources__instance = Any;

class org::allbinary::logic::system::security::licensing::LockedResources is java::lang::Object {
    has $.jf_LOCKED_DEMO_GAME_FEATURE_RESOURCE is rw = Any;

    submethod TWEAK() { $jci_LockedResources or org::allbinary::logic::system::security::licensing::LockedResources.jclinit; }

    method jclinit() {
        return if $jci_LockedResources;
        $jci_LockedResources = True;
        $jsf_LockedResources__instance = JR.c('org::allbinary::logic::system::security::licensing::LockedResources').new.jinit_LockedResources_0();
    }
    method jsget_instance() is rw { $jci_LockedResources or org::allbinary::logic::system::security::licensing::LockedResources.jclinit; $jsf_LockedResources__instance }

    method initFields_LockedResources() {
        $!jf_LOCKED_DEMO_GAME_FEATURE_RESOURCE = '/locked_demo_game_feature_64_by_64.png';
        self;
    }

    method jinit_LockedResources_0() {
        self.jinit_Object_0();
        self.initFields_LockedResources();
        self;
    }
    method getInstance_0() {
        $jci_LockedResources or org::allbinary::logic::system::security::licensing::LockedResources.jclinit;
        return $jsf_LockedResources__instance;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LockedResources', org::allbinary::logic::system::security::licensing::LockedResources);

