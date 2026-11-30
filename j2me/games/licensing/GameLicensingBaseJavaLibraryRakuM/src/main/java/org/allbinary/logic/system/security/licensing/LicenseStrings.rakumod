# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseStrings;
my $jsf_LicenseStrings__instance = Any;

class org::allbinary::logic::system::security::licensing::LicenseStrings is java::lang::Object {
    has $.jf_LOCKED is rw = Any;

    submethod TWEAK() { $jci_LicenseStrings or org::allbinary::logic::system::security::licensing::LicenseStrings.jclinit; }

    method jclinit() {
        return if $jci_LicenseStrings;
        $jci_LicenseStrings = True;
        $jsf_LicenseStrings__instance = JR.c('org::allbinary::logic::system::security::licensing::LicenseStrings').new.jinit_LicenseStrings_0();
    }
    method jsget_instance() is rw { $jci_LicenseStrings or org::allbinary::logic::system::security::licensing::LicenseStrings.jclinit; $jsf_LicenseStrings__instance }

    method initFields_LicenseStrings() {
        $!jf_LOCKED = 'Demo Locked Feature';
        self;
    }

    method jinit_LicenseStrings_0() {
        self.jinit_Object_0();
        self.initFields_LicenseStrings();
        self;
    }
    method getInstance_0() {
        $jci_LicenseStrings or org::allbinary::logic::system::security::licensing::LicenseStrings.jclinit;
        return $jsf_LicenseStrings__instance;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicenseStrings', org::allbinary::logic::system::security::licensing::LicenseStrings);

