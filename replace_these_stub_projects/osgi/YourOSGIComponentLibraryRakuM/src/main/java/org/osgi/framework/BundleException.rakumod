# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Exception;
my $jci_BundleException;

class org::osgi::framework::BundleException is java::lang::Exception {

    submethod TWEAK() { $jci_BundleException or org::osgi::framework::BundleException.jclinit; }

    method jclinit() {
        return if $jci_BundleException;
        $jci_BundleException = True;
        java::lang::Exception.jclinit;
    }

    method initFields_BundleException() {
        self;
    }

    method jinit_BundleException_0() {
        self.jinit_Exception_0();
        self.initFields_BundleException();
        self;
    }
}


JR.register('org::osgi::framework::BundleException', org::osgi::framework::BundleException);

