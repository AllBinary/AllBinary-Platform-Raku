# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerInterfaceFactoryInterface;

role org::allbinary::layer::LayerInterfaceFactoryInterface {
}

class org::allbinary::layer::LayerInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LayerInterfaceFactoryInterface;
        $jci_LayerInterfaceFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::layer::LayerInterfaceFactoryInterface', org::allbinary::layer::LayerInterfaceFactoryInterface);
JR.register('org::allbinary::layer::LayerInterfaceFactoryInterface_jstatics', org::allbinary::layer::LayerInterfaceFactoryInterface_jstatics);
#jdeclare: getNextInstance_4

