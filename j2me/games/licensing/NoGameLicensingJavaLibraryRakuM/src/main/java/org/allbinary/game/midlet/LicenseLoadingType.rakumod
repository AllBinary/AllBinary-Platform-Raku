# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseLoadingType;

class org::allbinary::game::midlet::LicenseLoadingType is java::lang::Object {

    submethod TWEAK() { $jci_LicenseLoadingType or org::allbinary::game::midlet::LicenseLoadingType.jclinit; }

    method jclinit() {
        return if $jci_LicenseLoadingType;
        $jci_LicenseLoadingType = True;
    }

    method initFields_LicenseLoadingType() {
        self;
    }
    method jinit_LicenseLoadingType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_LicenseLoadingType();
        self;
    }
}


JR.register('org::allbinary::game::midlet::LicenseLoadingType', org::allbinary::game::midlet::LicenseLoadingType);

