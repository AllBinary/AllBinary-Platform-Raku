# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerProcessorInterface;
my $jci_LayerProcessor;

class org::allbinary::layer::LayerProcessor is java::lang::Object does org::allbinary::layer::LayerProcessorInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_layerManager is rw = Any;

    submethod TWEAK() { $jci_LayerProcessor or org::allbinary::layer::LayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_LayerProcessor;
        $jci_LayerProcessor = True;
    }

    method initFields_LayerProcessor() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_LayerProcessor_1($layerManager is copy) {
        self.jinit_Object_0();
        self.initFields_LayerProcessor();
        $!jf_layerManager = $layerManager;
        self;
    }
    method processAt_3($allBinaryLayerManager is copy, $layerInterface is copy, $index is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method isProcessorLayer_1($layerInterface is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method getLayerManager_0() {
        return $!jf_layerManager;
    }
    method process_1($allBinaryLayerManager is copy) {
        my $layerManager = self.getLayerManager_0();
        my $size = $layerManager.getSize_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.processAt_3($allBinaryLayerManager, $layerManager.getLayerAt_1($index), $index);
        }
        }
    }
}


JR.register('org::allbinary::layer::LayerProcessor', org::allbinary::layer::LayerProcessor);

