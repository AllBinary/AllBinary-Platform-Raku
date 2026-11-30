# Generated Code Do Not Modify
# package org.allbinary.layer.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::event::LayerManagerEventListenerInterface;
my $jci_LayerManagerEventListener;

class org::allbinary::layer::event::LayerManagerEventListener is java::lang::Object does org::allbinary::layer::event::LayerManagerEventListenerInterface {

    submethod TWEAK() { $jci_LayerManagerEventListener or org::allbinary::layer::event::LayerManagerEventListener.jclinit; }

    method jclinit() {
        return if $jci_LayerManagerEventListener;
        $jci_LayerManagerEventListener = True;
    }

    method initFields_LayerManagerEventListener() {
        self;
    }

    method jinit_LayerManagerEventListener_0() {
        self.jinit_Object_0();
        self.initFields_LayerManagerEventListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
    }
    method onCreateLayerManagerEvent_1($layerManagerEvent is copy) {
    }
    method onDeleteLayerManagerEvent_1($layerManagerEvent is copy) {
    }
}


JR.register('org::allbinary::layer::event::LayerManagerEventListener', org::allbinary::layer::event::LayerManagerEventListener);

