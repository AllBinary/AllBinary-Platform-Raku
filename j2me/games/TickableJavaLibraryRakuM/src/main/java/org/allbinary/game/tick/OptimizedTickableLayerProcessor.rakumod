# Generated Code Do Not Modify
# package org.allbinary.game.tick
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_OptimizedTickableLayerProcessor;

class org::allbinary::game::tick::OptimizedTickableLayerProcessor is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_OptimizedTickableLayerProcessor or org::allbinary::game::tick::OptimizedTickableLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_OptimizedTickableLayerProcessor;
        $jci_OptimizedTickableLayerProcessor = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_OptimizedTickableLayerProcessor() {
        self;
    }
    method jinit_OptimizedTickableLayerProcessor_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::game::tick::OptimizedTickableLayerManager').new.jinit_OptimizedTickableLayerManager_0());
        self.initFields_OptimizedTickableLayerProcessor();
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


JR.register('org::allbinary::game::tick::OptimizedTickableLayerProcessor', org::allbinary::game::tick::OptimizedTickableLayerProcessor);

