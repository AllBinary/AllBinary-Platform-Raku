# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerCircularPool;
my $jci_PickupLayerCircularStaticPool;
my $jsf_PickupLayerCircularStaticPool__SINGLETON = Any;

class org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool is org::allbinary::layer::AllBinaryLayerCircularPool {

    submethod TWEAK() { $jci_PickupLayerCircularStaticPool or org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_PickupLayerCircularStaticPool;
        $jci_PickupLayerCircularStaticPool = True;
        org::allbinary::layer::AllBinaryLayerCircularPool.jclinit;
        $jsf_PickupLayerCircularStaticPool__SINGLETON = JR.c('org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool').new.jinit_PickupLayerCircularStaticPool_0();
    }
    method jsget_SINGLETON() is rw { $jci_PickupLayerCircularStaticPool or org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool.jclinit; $jsf_PickupLayerCircularStaticPool__SINGLETON }

    method initFields_PickupLayerCircularStaticPool() {
        self;
    }
    method jinit_PickupLayerCircularStaticPool_0() {
        self.jinit_AllBinaryLayerCircularPool_0();
        self.initFields_PickupLayerCircularStaticPool();
        self;
    }
    method getInstance_0() {
        $jci_PickupLayerCircularStaticPool or org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool.jclinit;
        return $jsf_PickupLayerCircularStaticPool__SINGLETON;
    }
    method getInstanceXYZ_4($pickedUpLayerInterfaceFactoryInterface is copy, $x is copy, $y is copy, $z is copy) {
        my $pickupLayer = self.getNextInstance_0();
        $pickupLayer.initXYZ_3($x, $y, $z);
        $pickupLayer.init_2($pickedUpLayerInterfaceFactoryInterface, $pickedUpLayerInterfaceFactoryInterface.getAnimationInterface_0());
        return $pickupLayer;
    }
}


JR.register('org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool', org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool);

