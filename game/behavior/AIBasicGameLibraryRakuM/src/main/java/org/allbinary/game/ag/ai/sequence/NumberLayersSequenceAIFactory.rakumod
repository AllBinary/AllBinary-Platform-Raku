# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.sequence
use v6.d;
need JR;
need java::lang::Object;
my $jci_NumberLayersSequenceAIFactory;

class org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAIFactory is java::lang::Object {

    submethod TWEAK() { $jci_NumberLayersSequenceAIFactory or org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAIFactory.jclinit; }

    method jclinit() {
        return if $jci_NumberLayersSequenceAIFactory;
        $jci_NumberLayersSequenceAIFactory = True;
    }

    method initFields_NumberLayersSequenceAIFactory() {
        self;
    }

    method jinit_NumberLayersSequenceAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_NumberLayersSequenceAIFactory();
        self;
    }
    method getInstance_4($numberOfEnemiesLeft is copy, $artificialIntelligenceInterface is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        return JR.c('org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAI').new.jinit_NumberLayersSequenceAI_4($numberOfEnemiesLeft, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAIFactory', org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAIFactory);

