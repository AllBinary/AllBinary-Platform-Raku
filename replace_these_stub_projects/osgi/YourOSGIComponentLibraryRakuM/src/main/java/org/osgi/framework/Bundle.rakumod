# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
my $jci_Bundle;

role org::osgi::framework::Bundle {
}

class org::osgi::framework::Bundle_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_Bundle;
        $jci_Bundle = True;
    }
    
    
    
}


JR.register('org::osgi::framework::Bundle', org::osgi::framework::Bundle);
JR.register('org::osgi::framework::Bundle_jstatics', org::osgi::framework::Bundle_jstatics);
#jdeclare: getSymbolicName_0 start_0 start_1

