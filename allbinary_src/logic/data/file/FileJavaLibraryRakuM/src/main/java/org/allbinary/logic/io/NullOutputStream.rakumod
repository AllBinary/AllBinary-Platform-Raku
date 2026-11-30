# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::OutputStream;
my $jci_NullOutputStream;
my $jsf_NullOutputStream__NULL_OUTPUT_STREAM = Any;

class org::allbinary::logic::io::NullOutputStream is java::io::OutputStream {

    submethod TWEAK() { $jci_NullOutputStream or org::allbinary::logic::io::NullOutputStream.jclinit; }

    method jclinit() {
        return if $jci_NullOutputStream;
        $jci_NullOutputStream = True;
        java::io::OutputStream.jclinit;
        $jsf_NullOutputStream__NULL_OUTPUT_STREAM = JR.c('org::allbinary::logic::io::NullOutputStream').new.jinit_NullOutputStream_0();
    }
    method jsget_NULL_OUTPUT_STREAM() is rw { $jci_NullOutputStream or org::allbinary::logic::io::NullOutputStream.jclinit; $jsf_NullOutputStream__NULL_OUTPUT_STREAM }

    method initFields_NullOutputStream() {
        self;
    }

    method jinit_NullOutputStream_0() {
        self.jinit_OutputStream_0();
        self.initFields_NullOutputStream();
        self;
    }
    multi method write_1(Int $b is copy) {
    }
    method write_3($b is copy, $off is copy, $len is copy) {
    }
    method close_0() {
    }
}


JR.register('org::allbinary::logic::io::NullOutputStream', org::allbinary::logic::io::NullOutputStream);

