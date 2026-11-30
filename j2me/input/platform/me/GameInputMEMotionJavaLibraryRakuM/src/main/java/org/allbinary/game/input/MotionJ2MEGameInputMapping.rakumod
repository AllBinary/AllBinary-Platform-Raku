# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::J2MEGameInputMapping;
my $jci_MotionJ2MEGameInputMapping;

class org::allbinary::game::input::MotionJ2MEGameInputMapping is org::allbinary::game::input::J2MEGameInputMapping {

    submethod TWEAK() { $jci_MotionJ2MEGameInputMapping or org::allbinary::game::input::MotionJ2MEGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_MotionJ2MEGameInputMapping;
        $jci_MotionJ2MEGameInputMapping = True;
        org::allbinary::game::input::J2MEGameInputMapping.jclinit;
    }

    method initFields_MotionJ2MEGameInputMapping() {
        self;
    }

    method jinit_MotionJ2MEGameInputMapping_0() {
        self.jinit_J2MEGameInputMapping_0();
        self.initFields_MotionJ2MEGameInputMapping();
        self;
    }
    method getDefault_0() {
        return JR.c('org::allbinary::game::input::MotionJ2MEDefaultGameInputMapping').new.jinit_MotionJ2MEDefaultGameInputMapping_0().getInputMapping_0();
    }
}


JR.register('org::allbinary::game::input::MotionJ2MEGameInputMapping', org::allbinary::game::input::MotionJ2MEGameInputMapping);

