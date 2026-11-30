# Generated Code Do Not Modify
# package org.allbinary.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_ArtificialIntelligenceLayerManager;

class org::allbinary::ai::ArtificialIntelligenceLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_ArtificialIntelligenceLayerManager or org::allbinary::ai::ArtificialIntelligenceLayerManager.jclinit; }

    method jclinit() {
        return if $jci_ArtificialIntelligenceLayerManager;
        $jci_ArtificialIntelligenceLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_ArtificialIntelligenceLayerManager() {
        self;
    }
    method jinit_ArtificialIntelligenceLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_ArtificialIntelligenceLayerManager();
        self;
    }
}


JR.register('org::allbinary::ai::ArtificialIntelligenceLayerManager', org::allbinary::ai::ArtificialIntelligenceLayerManager);

