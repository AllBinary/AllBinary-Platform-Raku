# Generated Code Do Not Modify
# package org.allbinary.game.tick
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_OptimizedTickableLayerManager;

class org::allbinary::game::tick::OptimizedTickableLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_OptimizedTickableLayerManager or org::allbinary::game::tick::OptimizedTickableLayerManager.jclinit; }

    method jclinit() {
        return if $jci_OptimizedTickableLayerManager;
        $jci_OptimizedTickableLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_OptimizedTickableLayerManager() {
        self;
    }
    method jinit_OptimizedTickableLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_OptimizedTickableLayerManager();
        self;
    }
}


JR.register('org::allbinary::game::tick::OptimizedTickableLayerManager', org::allbinary::game::tick::OptimizedTickableLayerManager);

