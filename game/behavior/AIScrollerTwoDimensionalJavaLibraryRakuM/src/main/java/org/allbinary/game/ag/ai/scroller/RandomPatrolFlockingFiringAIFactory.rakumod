# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_RandomPatrolFlockingFiringAIFactory;

class org::allbinary::game::ag::ai::scroller::RandomPatrolFlockingFiringAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_RandomPatrolFlockingFiringAIFactory or org::allbinary::game::ag::ai::scroller::RandomPatrolFlockingFiringAIFactory.jclinit; }

    method jclinit() {
        return if $jci_RandomPatrolFlockingFiringAIFactory;
        $jci_RandomPatrolFlockingFiringAIFactory = True;
    }

    method initFields_RandomPatrolFlockingFiringAIFactory() {
        self;
    }

    method jinit_RandomPatrolFlockingFiringAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_RandomPatrolFlockingFiringAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        my $artificialIntelligenceInterface = JR.newArray(2, Any);
        $artificialIntelligenceInterface[0] = JR.c('org::allbinary::game::ag::ai::scroller::RandomPatrolAI').new.jinit_RandomPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
        $artificialIntelligenceInterface[1] = JR.c('org::allbinary::game::ag::ai::scroller::TimedFireAI').new.jinit_TimedFireAI_3(1800, $ownerLayerInterface, $gameInput);
        return JR.c('org::allbinary::game::ag::ai::ArrayAI').new.jinit_ArrayAI_3($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::RandomPatrolFlockingFiringAIFactory', org::allbinary::game::ag::ai::scroller::RandomPatrolFlockingFiringAIFactory);

