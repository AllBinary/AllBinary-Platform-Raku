# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_PacePatrolAIFactory;

class org::allbinary::game::ag::ai::scroller::PacePatrolAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_PacePatrolAIFactory or org::allbinary::game::ag::ai::scroller::PacePatrolAIFactory.jclinit; }

    method jclinit() {
        return if $jci_PacePatrolAIFactory;
        $jci_PacePatrolAIFactory = True;
    }

    method initFields_PacePatrolAIFactory() {
        self;
    }

    method jinit_PacePatrolAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_PacePatrolAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        $hashtable.put_2(JR.c('org::allbinary::game::ag::ai::scroller::BasePatrolAI').jsget_MAX_DISTANCE, JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(220));
        return JR.c('org::allbinary::game::ag::ai::scroller::PacePatrolAI').new.jinit_PacePatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::PacePatrolAIFactory', org::allbinary::game::ag::ai::scroller::PacePatrolAIFactory);

