# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::DataInputStream;
my $jci_AbDataInputStream;

class org::allbinary::logic::io::AbDataInputStream is java::io::DataInputStream {

    submethod TWEAK() { $jci_AbDataInputStream or org::allbinary::logic::io::AbDataInputStream.jclinit; }

    method jclinit() {
        return if $jci_AbDataInputStream;
        $jci_AbDataInputStream = True;
        java::io::DataInputStream.jclinit;
    }

    method initFields_AbDataInputStream() {
        self;
    }
    method jinit_AbDataInputStream_1($out is copy) {
        self.jinit_DataInputStream_1($out);
        self.initFields_AbDataInputStream();
        self;
    }
}


JR.register('org::allbinary::logic::io::AbDataInputStream', org::allbinary::logic::io::AbDataInputStream);

