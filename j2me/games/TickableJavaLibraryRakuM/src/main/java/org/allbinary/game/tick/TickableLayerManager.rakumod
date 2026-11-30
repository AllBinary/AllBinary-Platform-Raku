# Generated Code Do Not Modify
# package org.allbinary.game.tick
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_TickableLayerManager;

class org::allbinary::game::tick::TickableLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_TickableLayerManager or org::allbinary::game::tick::TickableLayerManager.jclinit; }

    method jclinit() {
        return if $jci_TickableLayerManager;
        $jci_TickableLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_TickableLayerManager() {
        self;
    }
    method jinit_TickableLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_TickableLayerManager();
        self;
    }
}


JR.register('org::allbinary::game::tick::TickableLayerManager', org::allbinary::game::tick::TickableLayerManager);

