# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_SpecialFireGameInputInterfaceProcessor;

class org::allbinary::game::layer::special::SpecialFireGameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_SpecialFireGameInputInterfaceProcessor or org::allbinary::game::layer::special::SpecialFireGameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialFireGameInputInterfaceProcessor;
        $jci_SpecialFireGameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_SpecialFireGameInputInterfaceProcessor() {
        self;
    }
    method jinit_SpecialFireGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialFireGameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.fire_2($allbinaryLayerManager, $gameKeyEvent);
    }
}


JR.register('org::allbinary::game::layer::special::SpecialFireGameInputInterfaceProcessor', org::allbinary::game::layer::special::SpecialFireGameInputInterfaceProcessor);

