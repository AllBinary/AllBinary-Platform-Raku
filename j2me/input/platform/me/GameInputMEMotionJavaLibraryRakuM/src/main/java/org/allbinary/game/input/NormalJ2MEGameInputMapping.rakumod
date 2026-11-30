# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::J2MEGameInputMapping;
my $jci_NormalJ2MEGameInputMapping;

class org::allbinary::game::input::NormalJ2MEGameInputMapping is org::allbinary::game::input::J2MEGameInputMapping {

    submethod TWEAK() { $jci_NormalJ2MEGameInputMapping or org::allbinary::game::input::NormalJ2MEGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_NormalJ2MEGameInputMapping;
        $jci_NormalJ2MEGameInputMapping = True;
        org::allbinary::game::input::J2MEGameInputMapping.jclinit;
    }

    method initFields_NormalJ2MEGameInputMapping() {
        self;
    }

    method jinit_NormalJ2MEGameInputMapping_0() {
        self.jinit_J2MEGameInputMapping_0();
        self.initFields_NormalJ2MEGameInputMapping();
        self;
    }
    method getDefault_0() {
        return JR.c('org::allbinary::game::input::NormalJ2MEDefaultGameInputMapping').new.jinit_NormalJ2MEDefaultGameInputMapping_0().getInputMapping_0();
    }
}


JR.register('org::allbinary::game::input::NormalJ2MEGameInputMapping', org::allbinary::game::input::NormalJ2MEGameInputMapping);

