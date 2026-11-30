# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_Special1GameInputInterfaceProcessor;

class org::allbinary::game::layer::special::Special1GameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_Special1GameInputInterfaceProcessor or org::allbinary::game::layer::special::Special1GameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_Special1GameInputInterfaceProcessor;
        $jci_Special1GameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_Special1GameInputInterfaceProcessor() {
        self;
    }
    method jinit_Special1GameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_Special1GameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.special1_2($allbinaryLayerManager, $gameKeyEvent);
    }
}


JR.register('org::allbinary::game::layer::special::Special1GameInputInterfaceProcessor', org::allbinary::game::layer::special::Special1GameInputInterfaceProcessor);

