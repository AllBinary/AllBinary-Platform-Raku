# Generated Code Do Not Modify
# package org.allbinary.game.terrain
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::terrain::TerrainEventListenerInterface;
my $jci_TerrainEventListener;

class org::allbinary::game::terrain::TerrainEventListener is java::lang::Object does org::allbinary::game::terrain::TerrainEventListenerInterface {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_TerrainEventListener or org::allbinary::game::terrain::TerrainEventListener.jclinit; }

    method jclinit() {
        return if $jci_TerrainEventListener;
        $jci_TerrainEventListener = True;
    }

    method initFields_TerrainEventListener() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_TerrainEventListener_0() {
        self.jinit_Object_0();
        self.initFields_TerrainEventListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onTerrainEvent_1($terrainEvent is copy) {
        $!jf_list.clear_0();
        $!jf_list.add_1($terrainEvent);
    }
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::game::terrain::TerrainEventListener', org::allbinary::game::terrain::TerrainEventListener);

