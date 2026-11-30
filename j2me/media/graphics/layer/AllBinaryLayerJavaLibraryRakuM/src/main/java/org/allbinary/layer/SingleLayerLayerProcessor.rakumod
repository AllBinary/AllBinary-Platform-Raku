# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessor;
my $jci_SingleLayerLayerProcessor;

class org::allbinary::layer::SingleLayerLayerProcessor is org::allbinary::layer::LayerProcessor {

    submethod TWEAK() { $jci_SingleLayerLayerProcessor or org::allbinary::layer::SingleLayerLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_SingleLayerLayerProcessor;
        $jci_SingleLayerLayerProcessor = True;
        org::allbinary::layer::LayerProcessor.jclinit;
    }

    method initFields_SingleLayerLayerProcessor() {
        self;
    }
    method jinit_SingleLayerLayerProcessor_0() {
        self.jinit_LayerProcessor_1(JR.c('org::allbinary::layer::SingleLayerLayerManager').new.jinit_SingleLayerLayerManager_0());
        self.initFields_SingleLayerLayerProcessor();
        self;
    }
    method process_1($allBinaryLayerManager is copy) {
        my $layerManager = self.getLayerManager_0();
        self.processAt_3($allBinaryLayerManager, $layerManager.getLayerAt_1(0), 0);
    }
}


JR.register('org::allbinary::layer::SingleLayerLayerProcessor', org::allbinary::layer::SingleLayerLayerProcessor);

