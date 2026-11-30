# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_RandomPatrolAIFactory;

class org::allbinary::game::ag::ai::scroller::RandomPatrolAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_RandomPatrolAIFactory or org::allbinary::game::ag::ai::scroller::RandomPatrolAIFactory.jclinit; }

    method jclinit() {
        return if $jci_RandomPatrolAIFactory;
        $jci_RandomPatrolAIFactory = True;
    }

    method initFields_RandomPatrolAIFactory() {
        self;
    }

    method jinit_RandomPatrolAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_RandomPatrolAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        return JR.c('org::allbinary::game::ag::ai::scroller::RandomPatrolAI').new.jinit_RandomPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::RandomPatrolAIFactory', org::allbinary::game::ag::ai::scroller::RandomPatrolAIFactory);

