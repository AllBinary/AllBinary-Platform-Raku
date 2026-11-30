# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::DataOutputStream;
my $jci_AbDataOutputStream;

class org::allbinary::logic::io::AbDataOutputStream is java::io::DataOutputStream {

    submethod TWEAK() { $jci_AbDataOutputStream or org::allbinary::logic::io::AbDataOutputStream.jclinit; }

    method jclinit() {
        return if $jci_AbDataOutputStream;
        $jci_AbDataOutputStream = True;
        java::io::DataOutputStream.jclinit;
    }

    method initFields_AbDataOutputStream() {
        self;
    }
    method jinit_AbDataOutputStream_1($out is copy) {
        self.jinit_DataOutputStream_1($out);
        self.initFields_AbDataOutputStream();
        self;
    }
}


JR.register('org::allbinary::logic::io::AbDataOutputStream', org::allbinary::logic::io::AbDataOutputStream);

