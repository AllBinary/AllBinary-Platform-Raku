# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::scroller::PacePatrolAI;
my $jci_TerrainPatrolAI;

class org::allbinary::game::ag::ai::scroller::TerrainPatrolAI is org::allbinary::game::ag::ai::scroller::PacePatrolAI {
    has $.jf_terrainEventListener is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_CLIFF is rw = Any;

    submethod TWEAK() { $jci_TerrainPatrolAI or org::allbinary::game::ag::ai::scroller::TerrainPatrolAI.jclinit; }

    method jclinit() {
        return if $jci_TerrainPatrolAI;
        $jci_TerrainPatrolAI = True;
        org::allbinary::game::ag::ai::scroller::PacePatrolAI.jclinit;
    }

    method initFields_TerrainPatrolAI() {
        $!jf_terrainEventListener = JR.c('org::allbinary::game::terrain::TerrainEventListener').new.jinit_TerrainEventListener_0();
        $!jf_DOWN = JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_DOWN;
        $!jf_CLIFF = JR.c('org::allbinary::game::terrain::BasicTerrainInfo').new.jinit_BasicTerrainInfo_1($!jf_DOWN);
        self;
    }
    method jinit_TerrainPatrolAI_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_PacePatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
        self.initFields_TerrainPatrolAI();
        JR.c('org::allbinary::game::terrain::TerrainEventHandler').getInstance_1($ownerLayerInterface).addListener_1($!jf_terrainEventListener);
        $!jf_terrainEventListener.onTerrainEvent_1(JR.c('org::allbinary::game::terrain::TerrainEventCircularStaticPool').getInstance_0().getNext_1($!jf_CLIFF));
        self;
    }
    method update_0() {
        self.org::allbinary::game::ag::ai::scroller::PacePatrolAI::update_0();
        self.changeDirectionIfCliffReached_0();
    }
    method changeDirectionIfCliffReached_0() {
        my $list = $!jf_terrainEventListener.getList_0();
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $terrainEvent = $list.removeAt_1($index);
            my $basicTerrainInfo = $terrainEvent.getBasicTerrainInfo_0();
            my $angle = $basicTerrainInfo.getAngle_0();
            if ((JR.same($angle, $!jf_DOWN))) {
                self.nextDirection_0();
                if ((!self.jf_isFollowLimitedByTerrain)) {
                    self.jf_logUtil.putF_3('Following Limited', self, 'onTerrainEvent');
                    self.jf_isFollowLimitedByTerrain = True;
                }
            }
        }
        }
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::TerrainPatrolAI', org::allbinary::game::ag::ai::scroller::TerrainPatrolAI);

