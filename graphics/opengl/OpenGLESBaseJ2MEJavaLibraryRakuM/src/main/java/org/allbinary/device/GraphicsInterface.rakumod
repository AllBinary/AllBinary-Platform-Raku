# Generated Code Do Not Modify
# package org.allbinary.device
use v6.d;
need JR;
need java::lang::Object;
my $jci_GraphicsInterface;

role org::allbinary::device::GraphicsInterface {
}

class org::allbinary::device::GraphicsInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GraphicsInterface;
        $jci_GraphicsInterface = True;
    }
    
}


JR.register('org::allbinary::device::GraphicsInterface', org::allbinary::device::GraphicsInterface);
JR.register('org::allbinary::device::GraphicsInterface_jstatics', org::allbinary::device::GraphicsInterface_jstatics);
#jdeclare: setFontDebug_2

