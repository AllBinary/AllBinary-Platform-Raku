# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PCGameInputMapping;
my $jci_MotionLaptopGameInputMapping;

class org::allbinary::game::input::MotionLaptopGameInputMapping is org::allbinary::game::input::PCGameInputMapping {

    submethod TWEAK() { $jci_MotionLaptopGameInputMapping or org::allbinary::game::input::MotionLaptopGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_MotionLaptopGameInputMapping;
        $jci_MotionLaptopGameInputMapping = True;
        org::allbinary::game::input::PCGameInputMapping.jclinit;
    }

    method initFields_MotionLaptopGameInputMapping() {
        self;
    }

    method jinit_MotionLaptopGameInputMapping_0() {
        self.jinit_PCGameInputMapping_0();
        self.initFields_MotionLaptopGameInputMapping();
        self;
    }
    method getDefault_0() {
        return JR.c('org::allbinary::game::input::MotionLaptopDefaultGameInputMapping').new.jinit_MotionLaptopDefaultGameInputMapping_0().getInputMapping_0();
    }
}


JR.register('org::allbinary::game::input::MotionLaptopGameInputMapping', org::allbinary::game::input::MotionLaptopGameInputMapping);

