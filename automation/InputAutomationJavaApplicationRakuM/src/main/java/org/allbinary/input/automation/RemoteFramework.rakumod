# Generated Code Do Not Modify
# package org.allbinary.input.automation
use v6.d;
need JR;
need java::lang::Object;
my $jci_RemoteFramework;

role org::allbinary::input::automation::RemoteFramework {
}

class org::allbinary::input::automation::RemoteFramework_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_RemoteFramework;
        $jci_RemoteFramework = True;
    }
    
    
    
}


JR.register('org::allbinary::input::automation::RemoteFramework', org::allbinary::input::automation::RemoteFramework);
JR.register('org::allbinary::input::automation::RemoteFramework_jstatics', org::allbinary::input::automation::RemoteFramework_jstatics);
#jdeclare: connect_1 disconnect_1 getSystemProperties_1

