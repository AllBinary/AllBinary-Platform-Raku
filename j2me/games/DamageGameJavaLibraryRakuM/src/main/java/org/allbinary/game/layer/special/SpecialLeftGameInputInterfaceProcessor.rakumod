# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_SpecialLeftGameInputInterfaceProcessor;

class org::allbinary::game::layer::special::SpecialLeftGameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_SpecialLeftGameInputInterfaceProcessor or org::allbinary::game::layer::special::SpecialLeftGameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialLeftGameInputInterfaceProcessor;
        $jci_SpecialLeftGameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_SpecialLeftGameInputInterfaceProcessor() {
        self;
    }
    method jinit_SpecialLeftGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialLeftGameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.left_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialLeftGameInputInterfaceProcessor', org::allbinary::game::layer::special::SpecialLeftGameInputInterfaceProcessor);

