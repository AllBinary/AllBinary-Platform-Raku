# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_OptimizedGameInputLayerProcessorForCollidableLayer;

class org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_OptimizedGameInputLayerProcessorForCollidableLayer or org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer.jclinit; }

    method jclinit() {
        return if $jci_OptimizedGameInputLayerProcessorForCollidableLayer;
        $jci_OptimizedGameInputLayerProcessorForCollidableLayer = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_OptimizedGameInputLayerProcessorForCollidableLayer() {
        self;
    }
    method jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::game::input::OptimizedGameInputLayerManager').new.jinit_OptimizedGameInputLayerManager_0());
        self.initFields_OptimizedGameInputLayerProcessorForCollidableLayer();
        self;
    }
    method processAt_3($allBinaryLayerManager is copy, $layerInterface is copy, $index is copy) {
        my $gameInputInterface = $layerInterface;
        $gameInputInterface.processInput_1($allBinaryLayerManager);
    }
    method isProcessorLayer_1($layerInterface is copy) {
        if ($layerInterface.implmentsGameInputInterface_0()) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer', org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer);

