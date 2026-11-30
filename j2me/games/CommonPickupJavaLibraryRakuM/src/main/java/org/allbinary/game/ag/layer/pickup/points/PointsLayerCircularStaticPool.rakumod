# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerCircularPool;
my $jci_PointsLayerCircularStaticPool;

class org::allbinary::game::ag::layer::pickup::points::PointsLayerCircularStaticPool is org::allbinary::layer::AllBinaryLayerCircularPool {

    submethod TWEAK() { $jci_PointsLayerCircularStaticPool or org::allbinary::game::ag::layer::pickup::points::PointsLayerCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_PointsLayerCircularStaticPool;
        $jci_PointsLayerCircularStaticPool = True;
        org::allbinary::layer::AllBinaryLayerCircularPool.jclinit;
    }

    method initFields_PointsLayerCircularStaticPool() {
        self;
    }
    method jinit_PointsLayerCircularStaticPool_2($allbinaryLayerFactoryInterface is copy, $total is copy) {
        self.jinit_AllBinaryLayerCircularPool_0();
        self.initFields_PointsLayerCircularStaticPool();
        self.org::allbinary::layer::AllBinaryLayerCircularPool::initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total);
        self;
    }
    method visit_1($sourceLayerInterface is copy) {
        my $pointsLayer = self.getNextInstance_0();
        my $scoreableInterface = $sourceLayerInterface;
        $pointsLayer.visit_1($scoreableInterface);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::points::PointsLayerCircularStaticPool', org::allbinary::game::ag::layer::pickup::points::PointsLayerCircularStaticPool);

