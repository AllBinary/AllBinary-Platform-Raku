# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;

class org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer or org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclinit; }

    method jclinit() {
        return if $jci_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
        $jci_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer() {
        self;
    }
    method jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerManager').new.jinit_OptimizedAllBinaryCollisionLayerManager_0());
        self.initFields_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer();
        self;
    }
    method processAt_3($allBinaryLayerManager is copy, $layerInterface is copy, $startIndex is copy) {
        my $collidableInterfaceCompositeInterface = $layerInterface;
        my $collidableBase = $collidableInterfaceCompositeInterface.getCollidableInferface_0();
        if ($collidableBase.isCollidable_1($collidableInterfaceCompositeInterface)) {
            my $layerManager = self.getLayerManager_0();
            my $size = $layerManager.getSize_0();
            my $collidableInterfaceCompositeInterface2 = Any;
            my $collidableBase2 = Any;
            {
                my $index = JR.i32($startIndex + 1);
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $collidableInterfaceCompositeInterface2 = $layerManager.getLayerAt_1($index);
                $collidableBase2 = $collidableInterfaceCompositeInterface2.getCollidableInferface_0();
                if (($collidableBase2.isCollidable_1($collidableInterfaceCompositeInterface) && $collidableBase.isCollision_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2))) {
                    $collidableBase.collide_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2);
                    $collidableBase2.collide_2($collidableInterfaceCompositeInterface2, $collidableInterfaceCompositeInterface);
                }
            }
            }
        }
    }
    method isProcessorLayer_1($layerInterface is copy) {
        if ($layerInterface.implmentsCollidableInterface_0()) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer', org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer);

