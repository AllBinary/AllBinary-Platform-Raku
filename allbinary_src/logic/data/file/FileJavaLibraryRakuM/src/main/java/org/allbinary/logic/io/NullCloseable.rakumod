# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
need java::io::Closeable;
my $jci_NullCloseable;
my $jsf_NullCloseable__NULL_CLOSEABLE = Any;

class org::allbinary::logic::io::NullCloseable is java::lang::Object does java::io::Closeable {

    submethod TWEAK() { $jci_NullCloseable or org::allbinary::logic::io::NullCloseable.jclinit; }

    method jclinit() {
        return if $jci_NullCloseable;
        $jci_NullCloseable = True;
        $jsf_NullCloseable__NULL_CLOSEABLE = JR.c('org::allbinary::logic::io::NullCloseable').new.jinit_NullCloseable_0();
    }
    method jsget_NULL_CLOSEABLE() is rw { $jci_NullCloseable or org::allbinary::logic::io::NullCloseable.jclinit; $jsf_NullCloseable__NULL_CLOSEABLE }

    method initFields_NullCloseable() {
        self;
    }

    method jinit_NullCloseable_0() {
        self.jinit_Object_0();
        self.initFields_NullCloseable();
        self;
    }
    method close_0() {
    }
}


JR.register('org::allbinary::logic::io::NullCloseable', org::allbinary::logic::io::NullCloseable);

