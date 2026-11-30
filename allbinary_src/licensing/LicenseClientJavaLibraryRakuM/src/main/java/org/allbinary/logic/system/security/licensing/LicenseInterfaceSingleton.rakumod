# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseInterfaceSingleton;
my $jsf_LicenseInterfaceSingleton__licenseInterface = Any;

class org::allbinary::logic::system::security::licensing::LicenseInterfaceSingleton is java::lang::Object {

    submethod TWEAK() { $jci_LicenseInterfaceSingleton or org::allbinary::logic::system::security::licensing::LicenseInterfaceSingleton.jclinit; }

    method jclinit() {
        return if $jci_LicenseInterfaceSingleton;
        $jci_LicenseInterfaceSingleton = True;
        $jsf_LicenseInterfaceSingleton__licenseInterface = JR.c('org::allbinary::logic::system::security::licensing::AbeNoLicense').getInstance_0();
    }
    method jsget_licenseInterface() is rw { $jci_LicenseInterfaceSingleton or org::allbinary::logic::system::security::licensing::LicenseInterfaceSingleton.jclinit; $jsf_LicenseInterfaceSingleton__licenseInterface }

    method initFields_LicenseInterfaceSingleton() {
        self;
    }

    method jinit_LicenseInterfaceSingleton_0() {
        self.jinit_Object_0();
        self.initFields_LicenseInterfaceSingleton();
        self;
    }
    method getInstance_0() {
        $jci_LicenseInterfaceSingleton or org::allbinary::logic::system::security::licensing::LicenseInterfaceSingleton.jclinit;
        return $jsf_LicenseInterfaceSingleton__licenseInterface;
    }
    method init_1($licenseInterface is copy) {
        $jci_LicenseInterfaceSingleton or org::allbinary::logic::system::security::licensing::LicenseInterfaceSingleton.jclinit;
        if ((($licenseInterface).defined)) {
            $jsf_LicenseInterfaceSingleton__licenseInterface = $licenseInterface;
        }
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicenseInterfaceSingleton', org::allbinary::logic::system::security::licensing::LicenseInterfaceSingleton);

