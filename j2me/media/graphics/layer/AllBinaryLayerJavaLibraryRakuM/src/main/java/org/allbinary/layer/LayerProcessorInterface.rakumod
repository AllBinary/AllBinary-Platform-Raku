# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::BasicLayerProcessorInterface;
my $jci_LayerProcessorInterface;

role org::allbinary::layer::LayerProcessorInterface does org::allbinary::layer::BasicLayerProcessorInterface {
}

class org::allbinary::layer::LayerProcessorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LayerProcessorInterface;
        $jci_LayerProcessorInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::layer::LayerProcessorInterface', org::allbinary::layer::LayerProcessorInterface);
JR.register('org::allbinary::layer::LayerProcessorInterface_jstatics', org::allbinary::layer::LayerProcessorInterface_jstatics);
#jdeclare: getLayerManager_0 processAt_3 isProcessorLayer_1

