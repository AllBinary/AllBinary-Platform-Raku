# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_LurchRotationAIFactory;

class org::allbinary::game::ag::ai::LurchRotationAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_LurchRotationAIFactory or org::allbinary::game::ag::ai::LurchRotationAIFactory.jclinit; }

    method jclinit() {
        return if $jci_LurchRotationAIFactory;
        $jci_LurchRotationAIFactory = True;
    }

    method initFields_LurchRotationAIFactory() {
        self;
    }

    method jinit_LurchRotationAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_LurchRotationAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        return JR.c('org::allbinary::game::ag::ai::LurchRotationAI').new.jinit_LurchRotationAI_2($ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::LurchRotationAIFactory', org::allbinary::game::ag::ai::LurchRotationAIFactory);

