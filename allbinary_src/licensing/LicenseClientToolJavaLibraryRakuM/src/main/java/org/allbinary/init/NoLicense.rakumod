# Generated Code Do Not Modify
# package org.allbinary.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_NoLicense;

class org::allbinary::init::NoLicense is java::lang::Object {

    submethod TWEAK() { $jci_NoLicense or org::allbinary::init::NoLicense.jclinit; }

    method jclinit() {
        return if $jci_NoLicense;
        $jci_NoLicense = True;
    }

    method initFields_NoLicense() {
        self;
    }
    method jinit_NoLicense_0() {
        self.jinit_Object_0();
        self.initFields_NoLicense();
        self;
    }
    method init_2($classLoader is copy, $pathString is copy) {
        $jci_NoLicense or org::allbinary::init::NoLicense.jclinit;
        JR.c('org::allbinary::globals::Globals').init_2($classLoader, $pathString);
    }
}


JR.register('org::allbinary::init::NoLicense', org::allbinary::init::NoLicense);

