# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::Writer;
my $jci_NullWriter;
my $jsf_NullWriter__NULL_WRITER = Any;

class org::allbinary::logic::io::NullWriter is java::io::Writer {

    submethod TWEAK() { $jci_NullWriter or org::allbinary::logic::io::NullWriter.jclinit; }

    method jclinit() {
        return if $jci_NullWriter;
        $jci_NullWriter = True;
        java::io::Writer.jclinit;
        $jsf_NullWriter__NULL_WRITER = JR.c('org::allbinary::logic::io::NullWriter').new.jinit_NullWriter_0();
    }
    method jsget_NULL_WRITER() is rw { $jci_NullWriter or org::allbinary::logic::io::NullWriter.jclinit; $jsf_NullWriter__NULL_WRITER }

    method initFields_NullWriter() {
        self;
    }

    method jinit_NullWriter_0() {
        self.jinit_Writer_0();
        self.initFields_NullWriter();
        self;
    }
    multi method write_1(Int $c is copy) {
    }
    multi method write_3($cbuf is copy where { !.defined || $_ ~~ Positional }, Int $off is copy, Int $len is copy) {
    }
    multi method write_1($str is copy where { !.defined || $_ ~~ Str }) {
    }
    multi method write_3($str is copy where { !.defined || $_ ~~ Str }, Int $off is copy, Int $len is copy) {
    }
    method flush_0() {
    }
    method close_0() {
    }
}


JR.register('org::allbinary::logic::io::NullWriter', org::allbinary::logic::io::NullWriter);

