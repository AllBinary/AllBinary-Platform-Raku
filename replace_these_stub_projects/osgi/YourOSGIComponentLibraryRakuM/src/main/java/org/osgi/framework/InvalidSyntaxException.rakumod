# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Exception;
my $jci_InvalidSyntaxException;

class org::osgi::framework::InvalidSyntaxException is java::lang::Exception {

    submethod TWEAK() { $jci_InvalidSyntaxException or org::osgi::framework::InvalidSyntaxException.jclinit; }

    method jclinit() {
        return if $jci_InvalidSyntaxException;
        $jci_InvalidSyntaxException = True;
        java::lang::Exception.jclinit;
    }

    method initFields_InvalidSyntaxException() {
        self;
    }

    method jinit_InvalidSyntaxException_0() {
        self.jinit_Exception_0();
        self.initFields_InvalidSyntaxException();
        self;
    }
}


JR.register('org::osgi::framework::InvalidSyntaxException', org::osgi::framework::InvalidSyntaxException);

