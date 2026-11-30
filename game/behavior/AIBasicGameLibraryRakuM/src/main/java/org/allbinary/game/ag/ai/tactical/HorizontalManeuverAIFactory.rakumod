# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.tactical
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_HorizontalManeuverAIFactory;

class org::allbinary::game::ag::ai::tactical::HorizontalManeuverAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_HorizontalManeuverAIFactory or org::allbinary::game::ag::ai::tactical::HorizontalManeuverAIFactory.jclinit; }

    method jclinit() {
        return if $jci_HorizontalManeuverAIFactory;
        $jci_HorizontalManeuverAIFactory = True;
    }

    method initFields_HorizontalManeuverAIFactory() {
        self;
    }

    method jinit_HorizontalManeuverAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_HorizontalManeuverAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        return JR.c('org::allbinary::game::ag::ai::tactical::HorizontalManeuverAI').new.jinit_HorizontalManeuverAI_2($ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::tactical::HorizontalManeuverAIFactory', org::allbinary::game::ag::ai::tactical::HorizontalManeuverAIFactory);

