# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenListenerInterface;

role org::allbinary::graphics::ScreenListenerInterface {
}

class org::allbinary::graphics::ScreenListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ScreenListenerInterface;
        $jci_ScreenListenerInterface = True;
    }
    
    
}


JR.register('org::allbinary::graphics::ScreenListenerInterface', org::allbinary::graphics::ScreenListenerInterface);
JR.register('org::allbinary::graphics::ScreenListenerInterface_jstatics', org::allbinary::graphics::ScreenListenerInterface_jstatics);
#jdeclare: onFullScreen_1 onFullScreenDisplay_0

