# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerCircularPool;
my $jci_LifeLayerCircularStaticPool;

class org::allbinary::game::ag::layer::pickup::life::LifeLayerCircularStaticPool is org::allbinary::layer::AllBinaryLayerCircularPool {

    submethod TWEAK() { $jci_LifeLayerCircularStaticPool or org::allbinary::game::ag::layer::pickup::life::LifeLayerCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_LifeLayerCircularStaticPool;
        $jci_LifeLayerCircularStaticPool = True;
        org::allbinary::layer::AllBinaryLayerCircularPool.jclinit;
    }

    method initFields_LifeLayerCircularStaticPool() {
        self;
    }
    method jinit_LifeLayerCircularStaticPool_2($allbinaryLayerFactoryInterface is copy, $total is copy) {
        self.jinit_AllBinaryLayerCircularPool_0();
        self.initFields_LifeLayerCircularStaticPool();
        self.org::allbinary::layer::AllBinaryLayerCircularPool::initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total);
        self;
    }
    method visit_1($sourceLayerInterface is copy) {
        my $lifeLayer = self.getNextInstance_0();
        my $lifeInterfaceCompositeInterface = $sourceLayerInterface;
        my $lifeInterface = $lifeInterfaceCompositeInterface.getLifeInterface_0();
        $lifeLayer.visit_1($lifeInterface);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::life::LifeLayerCircularStaticPool', org::allbinary::game::ag::layer::pickup::life::LifeLayerCircularStaticPool);

