# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_DestroyEventCircularStaticPool;
my $jsf_DestroyEventCircularStaticPool__instance = Any;

class org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool is java::lang::Object {
    has $.jf_EVENT_POOL is rw = Any;

    submethod TWEAK() { $jci_DestroyEventCircularStaticPool or org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_DestroyEventCircularStaticPool;
        $jci_DestroyEventCircularStaticPool = True;
        $jsf_DestroyEventCircularStaticPool__instance = JR.c('org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool').new.jinit_DestroyEventCircularStaticPool_0();
    }
    method jsget_instance() is rw { $jci_DestroyEventCircularStaticPool or org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool.jclinit; $jsf_DestroyEventCircularStaticPool__instance }

    method initFields_DestroyEventCircularStaticPool() {
        $!jf_EVENT_POOL = JR.c('org::allbinary::logic::util::event::AllBinaryEventCircularPool').new.jinit_AllBinaryEventCircularPool_1(20);
        self;
    }
    method getInstance_0() {
        $jci_DestroyEventCircularStaticPool or org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool.jclinit;
        return $jsf_DestroyEventCircularStaticPool__instance;
    }
    method jinit_DestroyEventCircularStaticPool_0() {
        self.jinit_Object_0();
        self.initFields_DestroyEventCircularStaticPool();
        self;
    }
    method init_1($combatGameCanvas is copy) {
        $!jf_EVENT_POOL.initAllBinaryEventCircularPool_1(JR.c('org::allbinary::game::combat::destroy::event::DestroyEventFactory').new.jinit_DestroyEventFactory_1($combatGameCanvas));
    }
    method getInstanceForLayer_1($layerInterface is copy) {
        my $destroyedEvent = $!jf_EVENT_POOL.getNextInstance_0();
        $destroyedEvent.setLayerInterfaceForCircularStaticPool_1($layerInterface);
        return $destroyedEvent;
    }
}


JR.register('org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool', org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool);

