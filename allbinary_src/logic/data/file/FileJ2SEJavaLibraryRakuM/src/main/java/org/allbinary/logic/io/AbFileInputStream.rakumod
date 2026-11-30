# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::FileInputStream;
my $jci_AbFileInputStream;

class org::allbinary::logic::io::AbFileInputStream is java::io::FileInputStream {

    submethod TWEAK() { $jci_AbFileInputStream or org::allbinary::logic::io::AbFileInputStream.jclinit; }

    method jclinit() {
        return if $jci_AbFileInputStream;
        $jci_AbFileInputStream = True;
        java::io::FileInputStream.jclinit;
    }

    method initFields_AbFileInputStream() {
        self;
    }
    method jinit_AbFileInputStream_1($name is copy) {
        self.jinit_FileInputStream_1($name);
        self.initFields_AbFileInputStream();
        self;
    }
    method createFromAbFile_1($file is copy) {
        $jci_AbFileInputStream or org::allbinary::logic::io::AbFileInputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileInputStream').new.jinit_AbFileInputStream_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($file).getPath_0());
    }
    method createFromFile_1($file is copy) {
        $jci_AbFileInputStream or org::allbinary::logic::io::AbFileInputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileInputStream').new.jinit_AbFileInputStream_1($file.getPath_0());
    }
}


JR.register('org::allbinary::logic::io::AbFileInputStream', org::allbinary::logic::io::AbFileInputStream);

