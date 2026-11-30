# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::io::AbFileInputStream;
my $jci_AbFileLocalInputStream;

class org::allbinary::logic::io::AbFileLocalInputStream is org::allbinary::logic::io::AbFileInputStream {

    submethod TWEAK() { $jci_AbFileLocalInputStream or org::allbinary::logic::io::AbFileLocalInputStream.jclinit; }

    method jclinit() {
        return if $jci_AbFileLocalInputStream;
        $jci_AbFileLocalInputStream = True;
        org::allbinary::logic::io::AbFileInputStream.jclinit;
    }

    method initFields_AbFileLocalInputStream() {
        self;
    }
    method jinit_AbFileLocalInputStream_1($file is copy) {
        self.jinit_AbFileInputStream_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($file).getPath_0());
        self.initFields_AbFileLocalInputStream();
        self;
    }
}


JR.register('org::allbinary::logic::io::AbFileLocalInputStream', org::allbinary::logic::io::AbFileLocalInputStream);

