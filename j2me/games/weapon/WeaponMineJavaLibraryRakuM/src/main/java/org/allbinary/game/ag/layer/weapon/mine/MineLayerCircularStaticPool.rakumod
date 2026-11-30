# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine
use v6.d;
need JR;
need java::lang::Object;
my $jci_MineLayerCircularStaticPool;
my $jsf_MineLayerCircularStaticPool__WEAPON_LAYER_CIRCULAR_STATIC_POOL = Any;

class org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool is java::lang::Object {

    submethod TWEAK() { $jci_MineLayerCircularStaticPool or org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_MineLayerCircularStaticPool;
        $jci_MineLayerCircularStaticPool = True;
        $jsf_MineLayerCircularStaticPool__WEAPON_LAYER_CIRCULAR_STATIC_POOL = JR.c('org::allbinary::game::layer::weapon::WeaponLayerCircularPool').new.jinit_WeaponLayerCircularPool_0();
    }
    method jsget_WEAPON_LAYER_CIRCULAR_STATIC_POOL() is rw { $jci_MineLayerCircularStaticPool or org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool.jclinit; $jsf_MineLayerCircularStaticPool__WEAPON_LAYER_CIRCULAR_STATIC_POOL }

    method initFields_MineLayerCircularStaticPool() {
        self;
    }

    method jinit_MineLayerCircularStaticPool_0() {
        self.jinit_Object_0();
        self.initFields_MineLayerCircularStaticPool();
        self;
    }
    method init_1($viewPositionFactoryInterface is copy) {
        $jci_MineLayerCircularStaticPool or org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool.jclinit;
        JR.c('org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory').init_0();
        $jsf_MineLayerCircularStaticPool__WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool_2(JR.c('org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory').new.jinit_MineLayerFactory_1($viewPositionFactoryInterface), 20);
    }
    method getInstance_0() {
        $jci_MineLayerCircularStaticPool or org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool.jclinit;
        return $jsf_MineLayerCircularStaticPool__WEAPON_LAYER_CIRCULAR_STATIC_POOL;
    }
}


JR.register('org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool', org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool);

