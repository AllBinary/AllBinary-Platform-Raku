# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_SingleLayerLayerManager;

class org::allbinary::layer::SingleLayerLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_SingleLayerLayerManager or org::allbinary::layer::SingleLayerLayerManager.jclinit; }

    method jclinit() {
        return if $jci_SingleLayerLayerManager;
        $jci_SingleLayerLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_SingleLayerLayerManager() {
        self;
    }
    method jinit_SingleLayerLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_SingleLayerLayerManager();
        self;
    }
}


JR.register('org::allbinary::layer::SingleLayerLayerManager', org::allbinary::layer::SingleLayerLayerManager);

