# Generated Code Do Not Modify
# package org.allbinary.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;

class org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer or org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclinit; }

    method jclinit() {
        return if $jci_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
        $jci_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer() {
        self;
    }
    method jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::ai::OptimizedArtificialIntelligenceLayerManager').new.jinit_OptimizedArtificialIntelligenceLayerManager_0());
        self.initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer();
        self;
    }
    method processAt_3($allBinaryLayerManager is copy, $layerInterface is copy, $index is copy) {
        my $artificialIntelligenceCompositeInterface = $layerInterface;
        $artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface_0().processAI_1($allBinaryLayerManager);
    }
    method isProcessorLayer_1($layerInterface is copy) {
        if ($layerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer', org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer);

