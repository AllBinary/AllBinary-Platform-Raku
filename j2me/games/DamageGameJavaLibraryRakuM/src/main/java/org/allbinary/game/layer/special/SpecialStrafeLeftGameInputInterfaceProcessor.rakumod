# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_SpecialStrafeLeftGameInputInterfaceProcessor;

class org::allbinary::game::layer::special::SpecialStrafeLeftGameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_SpecialStrafeLeftGameInputInterfaceProcessor or org::allbinary::game::layer::special::SpecialStrafeLeftGameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialStrafeLeftGameInputInterfaceProcessor;
        $jci_SpecialStrafeLeftGameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_SpecialStrafeLeftGameInputInterfaceProcessor() {
        self;
    }
    method jinit_SpecialStrafeLeftGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialStrafeLeftGameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.strafeLeft_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialStrafeLeftGameInputInterfaceProcessor', org::allbinary::game::layer::special::SpecialStrafeLeftGameInputInterfaceProcessor);

