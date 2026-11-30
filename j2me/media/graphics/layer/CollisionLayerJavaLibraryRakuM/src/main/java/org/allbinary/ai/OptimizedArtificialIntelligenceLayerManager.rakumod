# Generated Code Do Not Modify
# package org.allbinary.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_OptimizedArtificialIntelligenceLayerManager;

class org::allbinary::ai::OptimizedArtificialIntelligenceLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_OptimizedArtificialIntelligenceLayerManager or org::allbinary::ai::OptimizedArtificialIntelligenceLayerManager.jclinit; }

    method jclinit() {
        return if $jci_OptimizedArtificialIntelligenceLayerManager;
        $jci_OptimizedArtificialIntelligenceLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_OptimizedArtificialIntelligenceLayerManager() {
        self;
    }
    method jinit_OptimizedArtificialIntelligenceLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_OptimizedArtificialIntelligenceLayerManager();
        self;
    }
}


JR.register('org::allbinary::ai::OptimizedArtificialIntelligenceLayerManager', org::allbinary::ai::OptimizedArtificialIntelligenceLayerManager);

