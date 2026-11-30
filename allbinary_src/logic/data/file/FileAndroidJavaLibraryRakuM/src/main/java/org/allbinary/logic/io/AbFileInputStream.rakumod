# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::InputStream;
my $jci_AbFileInputStream;

class org::allbinary::logic::io::AbFileInputStream is java::io::InputStream {
    has $.jf_fileInputStream is rw = Any;

    submethod TWEAK() { $jci_AbFileInputStream or org::allbinary::logic::io::AbFileInputStream.jclinit; }

    method jclinit() {
        return if $jci_AbFileInputStream;
        $jci_AbFileInputStream = True;
        java::io::InputStream.jclinit;
    }

    method initFields_AbFileInputStream() {
        self;
    }
    method jinit_AbFileInputStream_1($fileInputStream is copy) {
        self.jinit_InputStream_0();
        self.initFields_AbFileInputStream();
        $!jf_fileInputStream = $fileInputStream;
        self;
    }
    method mark_1($readlimit is copy) {
        $!jf_fileInputStream.mark_1($readlimit);
    }
    method markSupported_0() {
        return $!jf_fileInputStream.markSupported_0();
    }
    method reset_0() {
        $!jf_fileInputStream.reset_0();
    }
    method available_0() {
        return $!jf_fileInputStream.available_0();
    }
    method close_0() {
        $!jf_fileInputStream.close_0();
    }
    method getChannel_0() {
        return $!jf_fileInputStream.getChannel_0();
    }
    method read_0() {
        return $!jf_fileInputStream.read_0();
    }
    method read_1($b is copy) {
        return $!jf_fileInputStream.read_1($b);
    }
    method read_3($buffer is copy, $offset is copy, $count is copy) {
        return $!jf_fileInputStream.read_3($buffer, $offset, $count);
    }
    method skip_1($n is copy) {
        return $!jf_fileInputStream.skip_1($n);
    }
}


JR.register('org::allbinary::logic::io::AbFileInputStream', org::allbinary::logic::io::AbFileInputStream);

