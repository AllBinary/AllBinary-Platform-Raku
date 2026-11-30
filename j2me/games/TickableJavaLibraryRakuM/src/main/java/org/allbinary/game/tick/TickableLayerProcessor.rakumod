# Generated Code Do Not Modify
# package org.allbinary.game.tick
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_TickableLayerProcessor;

class org::allbinary::game::tick::TickableLayerProcessor is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_TickableLayerProcessor or org::allbinary::game::tick::TickableLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_TickableLayerProcessor;
        $jci_TickableLayerProcessor = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_TickableLayerProcessor() {
        self;
    }
    method jinit_TickableLayerProcessor_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::game::tick::TickableLayerManager').new.jinit_TickableLayerManager_0());
        self.initFields_TickableLayerProcessor();
        self;
    }
    method processAt_3($allBinaryLayerManager is copy, $layerInterface is copy, $index is copy) {
        my $tickableInterface = $layerInterface;
        $tickableInterface.processTick_1($allBinaryLayerManager);
    }
    method isProcessorLayer_1($layerInterface is copy) {
        if ($layerInterface.implmentsTickableInterface_0()) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::game::tick::TickableLayerProcessor', org::allbinary::game::tick::TickableLayerProcessor);

