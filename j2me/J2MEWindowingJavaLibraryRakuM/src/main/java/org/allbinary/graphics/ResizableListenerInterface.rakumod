# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_ResizableListenerInterface;

role org::allbinary::graphics::ResizableListenerInterface {
}

class org::allbinary::graphics::ResizableListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ResizableListenerInterface;
        $jci_ResizableListenerInterface = True;
    }
    
}


JR.register('org::allbinary::graphics::ResizableListenerInterface', org::allbinary::graphics::ResizableListenerInterface);
JR.register('org::allbinary::graphics::ResizableListenerInterface_jstatics', org::allbinary::graphics::ResizableListenerInterface_jstatics);
#jdeclare: onResizable_1

