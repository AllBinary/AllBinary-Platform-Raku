# Generated Code Do Not Modify
# package org.allbinary.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_ArtificialIntelligenceLayerProcessor;

class org::allbinary::ai::ArtificialIntelligenceLayerProcessor is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_ArtificialIntelligenceLayerProcessor or org::allbinary::ai::ArtificialIntelligenceLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_ArtificialIntelligenceLayerProcessor;
        $jci_ArtificialIntelligenceLayerProcessor = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_ArtificialIntelligenceLayerProcessor() {
        self;
    }
    method jinit_ArtificialIntelligenceLayerProcessor_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::ai::ArtificialIntelligenceLayerManager').new.jinit_ArtificialIntelligenceLayerManager_0());
        self.initFields_ArtificialIntelligenceLayerProcessor();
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


JR.register('org::allbinary::ai::ArtificialIntelligenceLayerProcessor', org::allbinary::ai::ArtificialIntelligenceLayerProcessor);

