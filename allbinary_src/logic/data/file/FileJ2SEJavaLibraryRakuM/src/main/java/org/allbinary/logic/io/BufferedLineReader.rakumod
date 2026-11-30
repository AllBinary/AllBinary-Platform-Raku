# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_BufferedLineReader;

class org::allbinary::logic::io::BufferedLineReader is java::lang::Object {
    has $.jf_tmpIn is rw = Any;

    submethod TWEAK() { $jci_BufferedLineReader or org::allbinary::logic::io::BufferedLineReader.jclinit; }

    method jclinit() {
        return if $jci_BufferedLineReader;
        $jci_BufferedLineReader = True;
    }

    method initFields_BufferedLineReader() {
        self;
    }
    method jinit_BufferedLineReader_1($file is copy) {
        self.jinit_Object_0();
        self.initFields_BufferedLineReader();
        $!jf_tmpIn = JR.c('java::io::BufferedReader').new.jinit_BufferedReader_1(JR.c('java::io::FileReader').new.jinit_FileReader_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($file)));
        self;
    }
    method readUpToLines_1($readAheadIndex is copy) {
    }
    method readLine_0() {
        return $!jf_tmpIn.readLine_0();
    }
    method ready_0() {
        return $!jf_tmpIn.ready_0();
    }
    method getSize_0() {
        return 0;
    }
    method getCurrent_0() {
        return 0;
    }
}


JR.register('org::allbinary::logic::io::BufferedLineReader', org::allbinary::logic::io::BufferedLineReader);

