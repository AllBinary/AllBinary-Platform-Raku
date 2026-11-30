# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryLayerFactoryInterface;

role org::allbinary::layer::AllBinaryLayerFactoryInterface {
}

class org::allbinary::layer::AllBinaryLayerFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AllBinaryLayerFactoryInterface;
        $jci_AllBinaryLayerFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::layer::AllBinaryLayerFactoryInterface', org::allbinary::layer::AllBinaryLayerFactoryInterface);
JR.register('org::allbinary::layer::AllBinaryLayerFactoryInterface_jstatics', org::allbinary::layer::AllBinaryLayerFactoryInterface_jstatics);
#jdeclare: getInstance_0

