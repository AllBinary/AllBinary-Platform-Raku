# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbFileNativeUtil;

class org::allbinary::logic::io::file::AbFileNativeUtil is java::lang::Object {

    submethod TWEAK() { $jci_AbFileNativeUtil or org::allbinary::logic::io::file::AbFileNativeUtil.jclinit; }

    method jclinit() {
        return if $jci_AbFileNativeUtil;
        $jci_AbFileNativeUtil = True;
    }

    method initFields_AbFileNativeUtil() {
        self;
    }

    method jinit_AbFileNativeUtil_0() {
        self.jinit_Object_0();
        self.initFields_AbFileNativeUtil();
        self;
    }
    method get_1($file is copy) {
        $jci_AbFileNativeUtil or org::allbinary::logic::io::file::AbFileNativeUtil.jclinit;
        return $file.getFile_0();
    }
}


JR.register('org::allbinary::logic::io::file::AbFileNativeUtil', org::allbinary::logic::io::file::AbFileNativeUtil);

