# Generated Code Do Not Modify
# package org.allbinary.debug
use v6.d;
need JR;
need java::lang::Object;
my $jci_DebugInterface;

role org::allbinary::debug::DebugInterface {
}

class org::allbinary::debug::DebugInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DebugInterface;
        $jci_DebugInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::debug::DebugInterface', org::allbinary::debug::DebugInterface);
JR.register('org::allbinary::debug::DebugInterface_jstatics', org::allbinary::debug::DebugInterface_jstatics);
#jdeclare: start_0 stop_0 getStartTime_0 getMaxTime_0 isRunning_0

