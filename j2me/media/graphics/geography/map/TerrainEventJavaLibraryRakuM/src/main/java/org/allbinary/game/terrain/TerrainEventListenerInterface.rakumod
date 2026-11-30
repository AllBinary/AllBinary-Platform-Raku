# Generated Code Do Not Modify
# package org.allbinary.game.terrain
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_TerrainEventListenerInterface;

role org::allbinary::game::terrain::TerrainEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::terrain::TerrainEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TerrainEventListenerInterface;
        $jci_TerrainEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::terrain::TerrainEventListenerInterface', org::allbinary::game::terrain::TerrainEventListenerInterface);
JR.register('org::allbinary::game::terrain::TerrainEventListenerInterface_jstatics', org::allbinary::game::terrain::TerrainEventListenerInterface_jstatics);
#jdeclare: onTerrainEvent_1

