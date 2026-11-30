# Generated Code Do Not Modify
# package org.allbinary.game.collision.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_CollidableInterfaceLayerProcessor;

class org::allbinary::game::collision::layer::CollidableInterfaceLayerProcessor is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_CollidableInterfaceLayerProcessor or org::allbinary::game::collision::layer::CollidableInterfaceLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_CollidableInterfaceLayerProcessor;
        $jci_CollidableInterfaceLayerProcessor = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_CollidableInterfaceLayerProcessor() {
        self;
    }
    method jinit_CollidableInterfaceLayerProcessor_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::game::collision::layer::CollidableInterfaceLayerManager').new.jinit_CollidableInterfaceLayerManager_0());
        self.initFields_CollidableInterfaceLayerProcessor();
        self;
    }
    method processAt_3($allBinaryLayerManager is copy, $layerInterface is copy, $index is copy) {
        my $collidableInterfaceCompositeInterface = $layerInterface;
        if ($collidableInterfaceCompositeInterface.getCollidableInferface_0().isCollidable_1($collidableInterfaceCompositeInterface)) {
            JR.c('org::allbinary::game::collision::layer::AllBinaryCollisionManager').getInstance_0().process_3(self.getLayerManager_0(), $collidableInterfaceCompositeInterface, $index);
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


JR.register('org::allbinary::game::collision::layer::CollidableInterfaceLayerProcessor', org::allbinary::game::collision::layer::CollidableInterfaceLayerProcessor);

