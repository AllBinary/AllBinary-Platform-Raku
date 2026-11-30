# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
my $jci_BundleActivator;

role org::osgi::framework::BundleActivator {
}

class org::osgi::framework::BundleActivator_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BundleActivator;
        $jci_BundleActivator = True;
    }
}


JR.register('org::osgi::framework::BundleActivator', org::osgi::framework::BundleActivator);
JR.register('org::osgi::framework::BundleActivator_jstatics', org::osgi::framework::BundleActivator_jstatics);

