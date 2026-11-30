# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicLayerProcessorInterface;

role org::allbinary::layer::BasicLayerProcessorInterface {
}

class org::allbinary::layer::BasicLayerProcessorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BasicLayerProcessorInterface;
        $jci_BasicLayerProcessorInterface = True;
    }
    
}


JR.register('org::allbinary::layer::BasicLayerProcessorInterface', org::allbinary::layer::BasicLayerProcessorInterface);
JR.register('org::allbinary::layer::BasicLayerProcessorInterface_jstatics', org::allbinary::layer::BasicLayerProcessorInterface_jstatics);
#jdeclare: process_1

