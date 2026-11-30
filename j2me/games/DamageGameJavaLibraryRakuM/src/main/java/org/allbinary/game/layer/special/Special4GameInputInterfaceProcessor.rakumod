# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_Special4GameInputInterfaceProcessor;

class org::allbinary::game::layer::special::Special4GameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_Special4GameInputInterfaceProcessor or org::allbinary::game::layer::special::Special4GameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_Special4GameInputInterfaceProcessor;
        $jci_Special4GameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_Special4GameInputInterfaceProcessor() {
        self;
    }
    method jinit_Special4GameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_Special4GameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.special4_2($allbinaryLayerManager, $gameKeyEvent);
    }
}


JR.register('org::allbinary::game::layer::special::Special4GameInputInterfaceProcessor', org::allbinary::game::layer::special::Special4GameInputInterfaceProcessor);

