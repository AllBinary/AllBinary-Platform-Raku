# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::Reader;
my $jci_NullReader;
my $jsf_NullReader__NULL_READER = Any;

class org::allbinary::logic::io::NullReader is java::io::Reader {

    submethod TWEAK() { $jci_NullReader or org::allbinary::logic::io::NullReader.jclinit; }

    method jclinit() {
        return if $jci_NullReader;
        $jci_NullReader = True;
        java::io::Reader.jclinit;
        $jsf_NullReader__NULL_READER = JR.c('org::allbinary::logic::io::NullReader').new.jinit_NullReader_0();
    }
    method jsget_NULL_READER() is rw { $jci_NullReader or org::allbinary::logic::io::NullReader.jclinit; $jsf_NullReader__NULL_READER }

    method initFields_NullReader() {
        self;
    }

    method jinit_NullReader_0() {
        self.jinit_Reader_0();
        self.initFields_NullReader();
        self;
    }
    method read_0() {
        return JR.i32(-1);
    }
    method read_3($cbuf is copy, $off is copy, $len is copy) {
        return JR.i32(-1);
    }
    method ready_0() {
        return False;
    }
    method skip_1($n is copy) {
        return 0;
    }
    method close_0() {
    }
}


JR.register('org::allbinary::logic::io::NullReader', org::allbinary::logic::io::NullReader);

