# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_FullScreenInterface;

role org::allbinary::canvas::FullScreenInterface {
}

class org::allbinary::canvas::FullScreenInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_FullScreenInterface;
        $jci_FullScreenInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::canvas::FullScreenInterface', org::allbinary::canvas::FullScreenInterface);
JR.register('org::allbinary::canvas::FullScreenInterface_jstatics', org::allbinary::canvas::FullScreenInterface_jstatics);
#jdeclare: isFullScreenMode_0 setFullScreenMode_1 stopWaiting_0 waitOnNotify_1

