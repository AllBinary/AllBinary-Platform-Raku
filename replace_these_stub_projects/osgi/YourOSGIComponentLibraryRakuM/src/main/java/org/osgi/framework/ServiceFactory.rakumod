# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
my $jci_ServiceFactory;

role org::osgi::framework::ServiceFactory {
}

class org::osgi::framework::ServiceFactory_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ServiceFactory;
        $jci_ServiceFactory = True;
    }
}


JR.register('org::osgi::framework::ServiceFactory', org::osgi::framework::ServiceFactory);
JR.register('org::osgi::framework::ServiceFactory_jstatics', org::osgi::framework::ServiceFactory_jstatics);

