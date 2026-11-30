# Generated Code Do Not Modify
# package org.allbinary.layer.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_LayerManagerEventListenerInterface;

role org::allbinary::layer::event::LayerManagerEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::layer::event::LayerManagerEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LayerManagerEventListenerInterface;
        $jci_LayerManagerEventListenerInterface = True;
    }
    
    
}


JR.register('org::allbinary::layer::event::LayerManagerEventListenerInterface', org::allbinary::layer::event::LayerManagerEventListenerInterface);
JR.register('org::allbinary::layer::event::LayerManagerEventListenerInterface_jstatics', org::allbinary::layer::event::LayerManagerEventListenerInterface_jstatics);
#jdeclare: onCreateLayerManagerEvent_1 onDeleteLayerManagerEvent_1

