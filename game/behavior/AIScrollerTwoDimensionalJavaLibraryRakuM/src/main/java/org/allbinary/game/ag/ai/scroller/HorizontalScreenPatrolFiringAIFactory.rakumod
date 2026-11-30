# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_HorizontalScreenPatrolFiringAIFactory;

class org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolFiringAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_HorizontalScreenPatrolFiringAIFactory or org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolFiringAIFactory.jclinit; }

    method jclinit() {
        return if $jci_HorizontalScreenPatrolFiringAIFactory;
        $jci_HorizontalScreenPatrolFiringAIFactory = True;
    }

    method initFields_HorizontalScreenPatrolFiringAIFactory() {
        self;
    }

    method jinit_HorizontalScreenPatrolFiringAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_HorizontalScreenPatrolFiringAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        return JR.c('org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolAI').new.jinit_HorizontalScreenPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolFiringAIFactory', org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolFiringAIFactory);

