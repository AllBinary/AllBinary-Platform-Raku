# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_SpecialStrafeRightGameInputInterfaceProcessor;

class org::allbinary::game::layer::special::SpecialStrafeRightGameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_SpecialStrafeRightGameInputInterfaceProcessor or org::allbinary::game::layer::special::SpecialStrafeRightGameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialStrafeRightGameInputInterfaceProcessor;
        $jci_SpecialStrafeRightGameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_SpecialStrafeRightGameInputInterfaceProcessor() {
        self;
    }
    method jinit_SpecialStrafeRightGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialStrafeRightGameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.strafeRight_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialStrafeRightGameInputInterfaceProcessor', org::allbinary::game::layer::special::SpecialStrafeRightGameInputInterfaceProcessor);

