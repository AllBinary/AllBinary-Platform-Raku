# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Comparable;
my $jci_ServiceReference;

role org::osgi::framework::ServiceReference does java::lang::Comparable {
}

class org::osgi::framework::ServiceReference_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ServiceReference;
        $jci_ServiceReference = True;
    }
    
    
}


JR.register('org::osgi::framework::ServiceReference', org::osgi::framework::ServiceReference);
JR.register('org::osgi::framework::ServiceReference_jstatics', org::osgi::framework::ServiceReference_jstatics);
#jdeclare: getProperty_1 getPropertyKeys_0

