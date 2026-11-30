# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
my $jci_CountedPickedUpLayerInterfaceFactoryPool;
my $jsf_CountedPickedUpLayerInterfaceFactoryPool__SINGLETON = Any;

class org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool is java::lang::Object {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_CountedPickedUpLayerInterfaceFactoryPool or org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool.jclinit; }

    method jclinit() {
        return if $jci_CountedPickedUpLayerInterfaceFactoryPool;
        $jci_CountedPickedUpLayerInterfaceFactoryPool = True;
        $jsf_CountedPickedUpLayerInterfaceFactoryPool__SINGLETON = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool').new.jinit_CountedPickedUpLayerInterfaceFactoryPool_0();
    }
    method jsget_SINGLETON() is rw { $jci_CountedPickedUpLayerInterfaceFactoryPool or org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool.jclinit; $jsf_CountedPickedUpLayerInterfaceFactoryPool__SINGLETON }

    method initFields_CountedPickedUpLayerInterfaceFactoryPool() {
        self;
    }
    method jinit_CountedPickedUpLayerInterfaceFactoryPool_0() {
        self.jinit_Object_0();
        self.initFields_CountedPickedUpLayerInterfaceFactoryPool();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getList_0() {
        return $!jf_list;
    }
    method getInstance_0() {
        $jci_CountedPickedUpLayerInterfaceFactoryPool or org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool.jclinit;
        return $jsf_CountedPickedUpLayerInterfaceFactoryPool__SINGLETON;
    }
    method init_0() {
        $jci_CountedPickedUpLayerInterfaceFactoryPool or org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool.jclinit;
        $jsf_CountedPickedUpLayerInterfaceFactoryPool__SINGLETON = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool').new.jinit_CountedPickedUpLayerInterfaceFactoryPool_0();
    }
}


JR.register('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool', org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool);

