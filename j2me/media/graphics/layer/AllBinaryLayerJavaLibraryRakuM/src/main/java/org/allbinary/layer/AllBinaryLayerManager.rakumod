# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManager;
my $jci_AllBinaryLayerManager;

class org::allbinary::layer::AllBinaryLayerManager is org::allbinary::layer::LayerManager {
    has $.jf_layerManagerEventHandler is rw = Any;
    has $.jf_createLayerManagerEvent is rw = Any;
    has $.jf_deleteLayerManagerEvent is rw = Any;
    has $.jf_basicLayerProcessorArray is rw = Any;

    submethod TWEAK() { $jci_AllBinaryLayerManager or org::allbinary::layer::AllBinaryLayerManager.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryLayerManager;
        $jci_AllBinaryLayerManager = True;
        org::allbinary::layer::LayerManager.jclinit;
    }

    method initFields_AllBinaryLayerManager() {
        $!jf_layerManagerEventHandler = JR.c('org::allbinary::layer::event::LayerManagerEventHandler').getInstance_0();
        $!jf_createLayerManagerEvent = JR.c('org::allbinary::layer::event::LayerManagerEvent').new.jinit_LayerManagerEvent_2(self, $!jf_layerManagerEventHandler.jf_CREATE);
        $!jf_deleteLayerManagerEvent = JR.c('org::allbinary::layer::event::LayerManagerEvent').new.jinit_LayerManagerEvent_2(self, $!jf_layerManagerEventHandler.jf_DELETE);
        $!jf_basicLayerProcessorArray = JR.newArray(0, Any);
        self;
    }
    method jinit_AllBinaryLayerManager_0() {
        self.jinit_LayerManager_1(JR.c('org::allbinary::layer::LayerManagerNoDebug').getInstance_0());
        self.initFields_AllBinaryLayerManager();
        self;
    }
    method getLayerProcessorArray_0() {
        return $!jf_basicLayerProcessorArray;
    }
    method setLayerProcessorArray_1($layerProcessorArray is copy) {
        $!jf_basicLayerProcessorArray = $layerProcessorArray;
    }
    method log_0() {
        my $size = $!jf_basicLayerProcessorArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $layerProcessorInterface = $!jf_basicLayerProcessorArray[$index];
        }
        }
    }
    method append_1($layerInterface is copy) {
        if ((!self.contains_1($layerInterface))) {
            self.appendProcessors_1($layerInterface);
            self.org::allbinary::layer::LayerManager::append_1($layerInterface);
        }
    }
    method appendAt_2($layerInterface is copy, $index is copy) {
        if ((!self.contains_1($layerInterface))) {
            self.appendProcessors_1($layerInterface);
            self.org::allbinary::layer::LayerManager::appendAt_2($layerInterface, $index);
        }
    }
    method appendProcessors_1($layerInterface is copy) {
        $!jf_createLayerManagerEvent.setLayerInterface_1($layerInterface);
        $!jf_layerManagerEventHandler.fireEvent_1($!jf_createLayerManagerEvent);
        my $layerProcessorInterface = Any;
        {
            my $index = $!jf_basicLayerProcessorArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $layerProcessorInterface = $!jf_basicLayerProcessorArray[$index];
            if ($layerProcessorInterface.isProcessorLayer_1($layerInterface)) {
                $layerProcessorInterface.getLayerManager_0().append_1($layerInterface);
            }
        }
        }
    }
    method remove_1($layerInterface is copy) {
        $!jf_deleteLayerManagerEvent.setLayerInterface_1($layerInterface);
        $!jf_layerManagerEventHandler.fireDeleteEvent_1($!jf_deleteLayerManagerEvent);
        my $layerProcessorInterface = Any;
        {
            my $index = $!jf_basicLayerProcessorArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $layerProcessorInterface = $!jf_basicLayerProcessorArray[$index];
            $layerProcessorInterface.getLayerManager_0().remove_1($layerInterface);
        }
        }
        self.org::allbinary::layer::LayerManager::remove_1($layerInterface);
    }
    method process_0() {
        my $layerProcessorInterface = Any;
        my $size = $!jf_basicLayerProcessorArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $layerProcessorInterface = $!jf_basicLayerProcessorArray[$index];
            $layerProcessorInterface.process_1(self);
        }
        }
    }
    method cleanup_0() {
        my $layerProcessorInterface = Any;
        my $size = $!jf_basicLayerProcessorArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $layerProcessorInterface = $!jf_basicLayerProcessorArray[$index];
            $layerProcessorInterface.getLayerManager_0().cleanup_0();
        }
        }
        self.org::allbinary::layer::LayerManager::cleanup_0();
    }
}


JR.register('org::allbinary::layer::AllBinaryLayerManager', org::allbinary::layer::AllBinaryLayerManager);

