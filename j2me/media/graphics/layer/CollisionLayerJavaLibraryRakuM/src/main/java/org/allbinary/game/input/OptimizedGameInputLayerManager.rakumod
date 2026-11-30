# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_OptimizedGameInputLayerManager;

class org::allbinary::game::input::OptimizedGameInputLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_OptimizedGameInputLayerManager or org::allbinary::game::input::OptimizedGameInputLayerManager.jclinit; }

    method jclinit() {
        return if $jci_OptimizedGameInputLayerManager;
        $jci_OptimizedGameInputLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_OptimizedGameInputLayerManager() {
        self;
    }
    method jinit_OptimizedGameInputLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_OptimizedGameInputLayerManager();
        self;
    }
}


JR.register('org::allbinary::game::input::OptimizedGameInputLayerManager', org::allbinary::game::input::OptimizedGameInputLayerManager);

