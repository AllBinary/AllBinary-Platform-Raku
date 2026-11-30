# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::FileOutputStream;
my $jci_AbFileOutputStream;

class org::allbinary::logic::io::AbFileOutputStream is java::io::FileOutputStream {

    submethod TWEAK() { $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit; }

    method jclinit() {
        return if $jci_AbFileOutputStream;
        $jci_AbFileOutputStream = True;
        java::io::FileOutputStream.jclinit;
    }

    method initFields_AbFileOutputStream() {
        self;
    }
    method createFromAbFile_1($file is copy) {
        $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_2($file.getPath_0(), False);
    }
    method createFromAbFileAppend_2($file is copy, $append is copy) {
        $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_2($file.getPath_0(), $append);
    }
    method createFromFilePath_1($name is copy) {
        $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_2($name, False);
    }
    method createFromFilePathAppend_2($name is copy, $append is copy) {
        $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_2($name, $append);
    }
    method jinit_AbFileOutputStream_2($name is copy, $append is copy) {
        self.jinit_FileOutputStream_2($name, $append);
        self.initFields_AbFileOutputStream();
        self;
    }
}


JR.register('org::allbinary::logic::io::AbFileOutputStream', org::allbinary::logic::io::AbFileOutputStream);

