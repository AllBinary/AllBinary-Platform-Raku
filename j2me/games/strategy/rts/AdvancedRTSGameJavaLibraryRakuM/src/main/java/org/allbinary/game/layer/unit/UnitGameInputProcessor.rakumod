# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameInputProcessor;
my $jci_UnitGameInputProcessor;

class org::allbinary::game::layer::unit::UnitGameInputProcessor is org::allbinary::game::input::GameInputProcessor {
    has $.jf_unitLayer is rw = Any;

    submethod TWEAK() { $jci_UnitGameInputProcessor or org::allbinary::game::layer::unit::UnitGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_UnitGameInputProcessor;
        $jci_UnitGameInputProcessor = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_UnitGameInputProcessor() {
        self;
    }
    method jinit_UnitGameInputProcessor_1($unitLayer is copy) {
        self.jinit_GameInputProcessor_0();
        self.initFields_UnitGameInputProcessor();
        $!jf_unitLayer = $unitLayer;
        self;
    }
}


JR.register('org::allbinary::game::layer::unit::UnitGameInputProcessor', org::allbinary::game::layer::unit::UnitGameInputProcessor);

