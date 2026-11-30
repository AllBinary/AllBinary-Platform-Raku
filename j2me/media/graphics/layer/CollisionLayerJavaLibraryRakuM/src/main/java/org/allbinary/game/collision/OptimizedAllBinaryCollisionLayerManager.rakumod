# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_OptimizedAllBinaryCollisionLayerManager;

class org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_OptimizedAllBinaryCollisionLayerManager or org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerManager.jclinit; }

    method jclinit() {
        return if $jci_OptimizedAllBinaryCollisionLayerManager;
        $jci_OptimizedAllBinaryCollisionLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_OptimizedAllBinaryCollisionLayerManager() {
        self;
    }
    method jinit_OptimizedAllBinaryCollisionLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_OptimizedAllBinaryCollisionLayerManager();
        self;
    }
}


JR.register('org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerManager', org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerManager);

