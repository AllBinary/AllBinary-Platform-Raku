# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseType;

class org::allbinary::logic::system::security::licensing::LicenseType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_LicenseType or org::allbinary::logic::system::security::licensing::LicenseType.jclinit; }

    method jclinit() {
        return if $jci_LicenseType;
        $jci_LicenseType = True;
    }

    method initFields_LicenseType() {
        self;
    }
    method jinit_LicenseType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_LicenseType();
        self.setName_1($name);
        self;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicenseType', org::allbinary::logic::system::security::licensing::LicenseType);

