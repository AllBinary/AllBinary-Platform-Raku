# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_GameInputLayerManager;

class org::allbinary::game::input::GameInputLayerManager is org::allbinary::layer::LayerManager {

    submethod TWEAK() { $jci_GameInputLayerManager or org::allbinary::game::input::GameInputLayerManager.jclinit; }

    method jclinit() {
        return if $jci_GameInputLayerManager;
        $jci_GameInputLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_GameInputLayerManager() {
        self;
    }
    method jinit_GameInputLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_GameInputLayerManager();
        self;
    }
}


JR.register('org::allbinary::game::input::GameInputLayerManager', org::allbinary::game::input::GameInputLayerManager);

