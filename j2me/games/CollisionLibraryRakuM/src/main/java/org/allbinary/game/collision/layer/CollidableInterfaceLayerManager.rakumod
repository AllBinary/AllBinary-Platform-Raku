# Generated Code Do Not Modify
# package org.allbinary.game.collision.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_CollidableInterfaceLayerManager;

class org::allbinary::game::collision::layer::CollidableInterfaceLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_CollidableInterfaceLayerManager or org::allbinary::game::collision::layer::CollidableInterfaceLayerManager.jclinit; }

    method jclinit() {
        return if $jci_CollidableInterfaceLayerManager;
        $jci_CollidableInterfaceLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_CollidableInterfaceLayerManager() {
        self;
    }
    method jinit_CollidableInterfaceLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_CollidableInterfaceLayerManager();
        self;
    }
}


JR.register('org::allbinary::game::collision::layer::CollidableInterfaceLayerManager', org::allbinary::game::collision::layer::CollidableInterfaceLayerManager);

