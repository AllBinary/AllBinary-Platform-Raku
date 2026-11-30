# Generated Code Do Not Modify
# package org.allbinary.game.tracking
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerCircularPool;
my $jci_GenericTrackingLayerCircularStaticPool;
my $jsf_GenericTrackingLayerCircularStaticPool__SINGLETON = Any;

class org::allbinary::game::tracking::GenericTrackingLayerCircularStaticPool is org::allbinary::layer::AllBinaryLayerCircularPool {

    submethod TWEAK() { $jci_GenericTrackingLayerCircularStaticPool or org::allbinary::game::tracking::GenericTrackingLayerCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_GenericTrackingLayerCircularStaticPool;
        $jci_GenericTrackingLayerCircularStaticPool = True;
        org::allbinary::layer::AllBinaryLayerCircularPool.jclinit;
        $jsf_GenericTrackingLayerCircularStaticPool__SINGLETON = JR.c('org::allbinary::game::tracking::GenericTrackingLayerCircularStaticPool').new.jinit_GenericTrackingLayerCircularStaticPool_0();
    }
    method jsget_SINGLETON() is rw { $jci_GenericTrackingLayerCircularStaticPool or org::allbinary::game::tracking::GenericTrackingLayerCircularStaticPool.jclinit; $jsf_GenericTrackingLayerCircularStaticPool__SINGLETON }

    method initFields_GenericTrackingLayerCircularStaticPool() {
        self;
    }
    method jinit_GenericTrackingLayerCircularStaticPool_0() {
        self.jinit_AllBinaryLayerCircularPool_0();
        self.initFields_GenericTrackingLayerCircularStaticPool();
        self;
    }
    method getInstance_0() {
        $jci_GenericTrackingLayerCircularStaticPool or org::allbinary::game::tracking::GenericTrackingLayerCircularStaticPool.jclinit;
        return $jsf_GenericTrackingLayerCircularStaticPool__SINGLETON;
    }
}


JR.register('org::allbinary::game::tracking::GenericTrackingLayerCircularStaticPool', org::allbinary::game::tracking::GenericTrackingLayerCircularStaticPool);

