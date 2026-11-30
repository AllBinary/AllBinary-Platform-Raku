# Generated Code Do Not Modify
# package org.allbinary.game.tracking
use v6.d;
need JR;
need java::lang::Object;
my $jci_TrackingEventCircularStaticPool;
my $jsf_TrackingEventCircularStaticPool__instance = Any;

class org::allbinary::game::tracking::TrackingEventCircularStaticPool is java::lang::Object {
    has $.jf_EVENT_POOL is rw = Any;

    submethod TWEAK() { $jci_TrackingEventCircularStaticPool or org::allbinary::game::tracking::TrackingEventCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_TrackingEventCircularStaticPool;
        $jci_TrackingEventCircularStaticPool = True;
        $jsf_TrackingEventCircularStaticPool__instance = JR.c('org::allbinary::game::tracking::TrackingEventCircularStaticPool').new.jinit_TrackingEventCircularStaticPool_0();
    }
    method jsget_instance() is rw { $jci_TrackingEventCircularStaticPool or org::allbinary::game::tracking::TrackingEventCircularStaticPool.jclinit; $jsf_TrackingEventCircularStaticPool__instance }

    method initFields_TrackingEventCircularStaticPool() {
        $!jf_EVENT_POOL = JR.c('org::allbinary::logic::util::event::AllBinaryEventCircularPool').new.jinit_AllBinaryEventCircularPool_1(20);
        self;
    }

    method jinit_TrackingEventCircularStaticPool_0() {
        self.jinit_Object_0();
        self.initFields_TrackingEventCircularStaticPool();
        self;
    }
    method getInstance_0() {
        $jci_TrackingEventCircularStaticPool or org::allbinary::game::tracking::TrackingEventCircularStaticPool.jclinit;
        return $jsf_TrackingEventCircularStaticPool__instance;
    }
    method init_0() {
        $!jf_EVENT_POOL.initAllBinaryEventCircularPool_1(JR.c('org::allbinary::game::tracking::TrackingEventFactory').new.jinit_TrackingEventFactory_0());
    }
    method getNextInstance_1($layerInterface is copy) {
        my $trackingEvent = $!jf_EVENT_POOL.getNextInstance_0();
        $trackingEvent.setLayerInterfaceForCircularStaticPool_1($layerInterface);
        return $trackingEvent;
    }
}


JR.register('org::allbinary::game::tracking::TrackingEventCircularStaticPool', org::allbinary::game::tracking::TrackingEventCircularStaticPool);

