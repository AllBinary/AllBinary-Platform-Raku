# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_HorizontalRotationManeuverAIFactory;

class org::allbinary::game::ag::ai::HorizontalRotationManeuverAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_HorizontalRotationManeuverAIFactory or org::allbinary::game::ag::ai::HorizontalRotationManeuverAIFactory.jclinit; }

    method jclinit() {
        return if $jci_HorizontalRotationManeuverAIFactory;
        $jci_HorizontalRotationManeuverAIFactory = True;
    }

    method initFields_HorizontalRotationManeuverAIFactory() {
        self;
    }

    method jinit_HorizontalRotationManeuverAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_HorizontalRotationManeuverAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        return JR.c('org::allbinary::game::ag::ai::HorizontaRotationManeuverAI').new.jinit_HorizontaRotationManeuverAI_2($ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::HorizontalRotationManeuverAIFactory', org::allbinary::game::ag::ai::HorizontalRotationManeuverAIFactory);

