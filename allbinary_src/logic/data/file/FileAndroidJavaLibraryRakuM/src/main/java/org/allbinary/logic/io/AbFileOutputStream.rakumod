# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::OutputStream;
my $jci_AbFileOutputStream;

class org::allbinary::logic::io::AbFileOutputStream is java::io::OutputStream {
    has $.jf_fileOutputStream is rw = Any;

    submethod TWEAK() { $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit; }

    method jclinit() {
        return if $jci_AbFileOutputStream;
        $jci_AbFileOutputStream = True;
        java::io::OutputStream.jclinit;
    }

    method initFields_AbFileOutputStream() {
        self;
    }
    method createFromAbFile_1($file is copy) {
        $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_1(JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($file)));
    }
    method createFromAbFileAppend_2($file is copy, $append is copy) {
        $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_1(JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($file.getPath_0()));
    }
    method createFromFilePath_1($name is copy) {
        $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_1(JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($name));
    }
    method createFromFilePathAppend_2($name is copy, $append is copy) {
        $jci_AbFileOutputStream or org::allbinary::logic::io::AbFileOutputStream.jclinit;
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_1(JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($name));
    }
    method jinit_AbFileOutputStream_1($fileOutputStream is copy) {
        self.jinit_OutputStream_0();
        self.initFields_AbFileOutputStream();
        $!jf_fileOutputStream = $fileOutputStream;
        self;
    }
    method close_0() {
        $!jf_fileOutputStream.close_0();
    }
    method getChannel_0() {
        return $!jf_fileOutputStream.getChannel_0();
    }
    multi method write_1($buffer is copy where { !.defined || $_ ~~ Positional }) {
        $!jf_fileOutputStream.write_1($buffer);
    }
    method write_3($buffer is copy, $offset is copy, $count is copy) {
        $!jf_fileOutputStream.write_3($buffer, $offset, $count);
    }
    multi method write_1(Int $b is copy) {
        $!jf_fileOutputStream.write_1($b);
    }
}


JR.register('org::allbinary::logic::io::AbFileOutputStream', org::allbinary::logic::io::AbFileOutputStream);

