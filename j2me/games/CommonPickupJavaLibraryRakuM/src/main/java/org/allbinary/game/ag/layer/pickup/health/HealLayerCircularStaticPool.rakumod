# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerCircularPool;
my $jci_HealLayerCircularStaticPool;

class org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool is org::allbinary::layer::AllBinaryLayerCircularPool {

    submethod TWEAK() { $jci_HealLayerCircularStaticPool or org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_HealLayerCircularStaticPool;
        $jci_HealLayerCircularStaticPool = True;
        org::allbinary::layer::AllBinaryLayerCircularPool.jclinit;
    }

    method initFields_HealLayerCircularStaticPool() {
        self;
    }
    method jinit_HealLayerCircularStaticPool_2($allbinaryLayerFactoryInterface is copy, $total is copy) {
        self.jinit_AllBinaryLayerCircularPool_0();
        self.initFields_HealLayerCircularStaticPool();
        self.org::allbinary::layer::AllBinaryLayerCircularPool::initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total);
        self;
    }
    method visit_1($sourceLayerInterface is copy) {
        my $healLayer = self.getNextInstance_0();
        my $healthInterfaceCompositeInterface = $sourceLayerInterface;
        my $healthInterface = $healthInterfaceCompositeInterface.getHealthInterface_0();
        $healLayer.visit_1($healthInterface);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool', org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool);

