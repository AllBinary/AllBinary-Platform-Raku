# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbIOSystem;
my $jsf_AbIOSystem__instance = Any;

class org::allbinary::logic::io::AbIOSystem is java::lang::Object {
    has $.jf_type is rw = Any;

    submethod TWEAK() { $jci_AbIOSystem or org::allbinary::logic::io::AbIOSystem.jclinit; }

    method jclinit() {
        return if $jci_AbIOSystem;
        $jci_AbIOSystem = True;
        $jsf_AbIOSystem__instance = JR.c('org::allbinary::logic::io::AbIOSystem').new.jinit_AbIOSystem_0();
    }
    method jsget_instance() is rw { $jci_AbIOSystem or org::allbinary::logic::io::AbIOSystem.jclinit; $jsf_AbIOSystem__instance }

    method initFields_AbIOSystem() {
        $!jf_type = 'java.io';
        self;
    }

    method jinit_AbIOSystem_0() {
        self.jinit_Object_0();
        self.initFields_AbIOSystem();
        self;
    }
    method getInstance_0() {
        $jci_AbIOSystem or org::allbinary::logic::io::AbIOSystem.jclinit;
        return $jsf_AbIOSystem__instance;
    }
    method getType_0() {
        return $!jf_type;
    }
    method isType_1($type is copy) {
        if (($!jf_type.compareTo_1($type) == 0)) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::logic::io::AbIOSystem', org::allbinary::logic::io::AbIOSystem);

