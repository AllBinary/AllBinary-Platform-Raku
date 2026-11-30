# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PCGameInputMapping;
my $jci_LaptopGameInputMapping;

class org::allbinary::game::input::LaptopGameInputMapping is org::allbinary::game::input::PCGameInputMapping {

    submethod TWEAK() { $jci_LaptopGameInputMapping or org::allbinary::game::input::LaptopGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_LaptopGameInputMapping;
        $jci_LaptopGameInputMapping = True;
        org::allbinary::game::input::PCGameInputMapping.jclinit;
    }

    method initFields_LaptopGameInputMapping() {
        self;
    }

    method jinit_LaptopGameInputMapping_0() {
        self.jinit_PCGameInputMapping_0();
        self.initFields_LaptopGameInputMapping();
        self;
    }
    method getDefault_0() {
        return JR.c('org::allbinary::game::input::LaptopDefaultGameInputMapping').new.jinit_LaptopDefaultGameInputMapping_0().getInputMapping_0();
    }
}


JR.register('org::allbinary::game::input::LaptopGameInputMapping', org::allbinary::game::input::LaptopGameInputMapping);

