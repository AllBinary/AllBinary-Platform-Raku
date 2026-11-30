# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LockableFeature;

class org::allbinary::logic::system::security::licensing::LockableFeature is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_LockableFeature or org::allbinary::logic::system::security::licensing::LockableFeature.jclinit; }

    method jclinit() {
        return if $jci_LockableFeature;
        $jci_LockableFeature = True;
    }

    method initFields_LockableFeature() {
        self;
    }
    method jinit_LockableFeature_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_LockableFeature();
        $!jf_name = $name;
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LockableFeature', org::allbinary::logic::system::security::licensing::LockableFeature);

