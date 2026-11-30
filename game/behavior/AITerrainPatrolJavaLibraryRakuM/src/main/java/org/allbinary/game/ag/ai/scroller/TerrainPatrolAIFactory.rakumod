# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_TerrainPatrolAIFactory;

class org::allbinary::game::ag::ai::scroller::TerrainPatrolAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_TerrainPatrolAIFactory or org::allbinary::game::ag::ai::scroller::TerrainPatrolAIFactory.jclinit; }

    method jclinit() {
        return if $jci_TerrainPatrolAIFactory;
        $jci_TerrainPatrolAIFactory = True;
    }

    method initFields_TerrainPatrolAIFactory() {
        self;
    }

    method jinit_TerrainPatrolAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_TerrainPatrolAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        $hashtable.put_2(JR.c('org::allbinary::game::ag::ai::scroller::BasePatrolAI').jsget_MAX_DISTANCE, JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(220));
        return JR.c('org::allbinary::game::ag::ai::scroller::TerrainPatrolAI').new.jinit_TerrainPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::TerrainPatrolAIFactory', org::allbinary::game::ag::ai::scroller::TerrainPatrolAIFactory);

