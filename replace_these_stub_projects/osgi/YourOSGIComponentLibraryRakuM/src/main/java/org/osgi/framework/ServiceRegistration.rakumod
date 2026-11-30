# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
my $jci_ServiceRegistration;

role org::osgi::framework::ServiceRegistration {
}

class org::osgi::framework::ServiceRegistration_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ServiceRegistration;
        $jci_ServiceRegistration = True;
    }
    
}


JR.register('org::osgi::framework::ServiceRegistration', org::osgi::framework::ServiceRegistration);
JR.register('org::osgi::framework::ServiceRegistration_jstatics', org::osgi::framework::ServiceRegistration_jstatics);
#jdeclare: getReference_0

