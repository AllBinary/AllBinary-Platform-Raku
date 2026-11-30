# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_GameInputLayerProcessor;

class org::allbinary::game::input::GameInputLayerProcessor is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_GameInputLayerProcessor or org::allbinary::game::input::GameInputLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_GameInputLayerProcessor;
        $jci_GameInputLayerProcessor = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_GameInputLayerProcessor() {
        self;
    }
    method jinit_GameInputLayerProcessor_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::game::input::GameInputLayerManager').new.jinit_GameInputLayerManager_0());
        self.initFields_GameInputLayerProcessor();
        self;
    }
    method processAt_3($allBinaryLayerManager is copy, $layerInterface is copy, $index is copy) {
        my $gameInputInterface = $layerInterface;
        $gameInputInterface.processInput_1($allBinaryLayerManager);
    }
    method isProcessorLayer_1($layerInterface is copy) {
        if ($layerInterface.implmentsGameInputInterface_0()) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::game::input::GameInputLayerProcessor', org::allbinary::game::input::GameInputLayerProcessor);

