# Generated Code Do Not Modify
# package org.allbinary.game.terrain
use v6.d;
need JR;
need java::lang::Object;
my $jci_TerrainEventCircularStaticPool;
my $jsf_TerrainEventCircularStaticPool__instance = Any;

class org::allbinary::game::terrain::TerrainEventCircularStaticPool is java::lang::Object {
    has $.jf_EVENT_POOL is rw = Any;

    submethod TWEAK() { $jci_TerrainEventCircularStaticPool or org::allbinary::game::terrain::TerrainEventCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_TerrainEventCircularStaticPool;
        $jci_TerrainEventCircularStaticPool = True;
        $jsf_TerrainEventCircularStaticPool__instance = JR.c('org::allbinary::game::terrain::TerrainEventCircularStaticPool').new.jinit_TerrainEventCircularStaticPool_0();
    }
    method jsget_instance() is rw { $jci_TerrainEventCircularStaticPool or org::allbinary::game::terrain::TerrainEventCircularStaticPool.jclinit; $jsf_TerrainEventCircularStaticPool__instance }

    method initFields_TerrainEventCircularStaticPool() {
        $!jf_EVENT_POOL = JR.c('org::allbinary::logic::util::event::AllBinaryEventCircularPool').new.jinit_AllBinaryEventCircularPool_1(20);
        self;
    }

    method jinit_TerrainEventCircularStaticPool_0() {
        self.jinit_Object_0();
        self.initFields_TerrainEventCircularStaticPool();
        self;
    }
    method getInstance_0() {
        $jci_TerrainEventCircularStaticPool or org::allbinary::game::terrain::TerrainEventCircularStaticPool.jclinit;
        return $jsf_TerrainEventCircularStaticPool__instance;
    }
    method init_0() {
        $!jf_EVENT_POOL.initAllBinaryEventCircularPool_1(JR.c('org::allbinary::game::terrain::TerrainEventFactory').new.jinit_TerrainEventFactory_0());
    }
    method getNext_1($basicTerrainInfo is copy) {
        my $trackingEvent = $!jf_EVENT_POOL.getNextInstance_0();
        $trackingEvent.setBasicTerrainInfoForCircularStaticPool_1($basicTerrainInfo);
        return $trackingEvent;
    }
}


JR.register('org::allbinary::game::terrain::TerrainEventCircularStaticPool', org::allbinary::game::terrain::TerrainEventCircularStaticPool);

