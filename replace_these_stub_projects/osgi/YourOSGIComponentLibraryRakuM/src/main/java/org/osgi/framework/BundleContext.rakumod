# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
my $jci_BundleContext;

role org::osgi::framework::BundleContext {
}

class org::osgi::framework::BundleContext_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BundleContext;
        $jci_BundleContext = True;
    }
    
    
    
    
    
    
}


JR.register('org::osgi::framework::BundleContext', org::osgi::framework::BundleContext);
JR.register('org::osgi::framework::BundleContext_jstatics', org::osgi::framework::BundleContext_jstatics);
#jdeclare: getBundles_0 installBundle_1 registerService_3 getService_1 getServiceReferences_2 getServiceReference_1

