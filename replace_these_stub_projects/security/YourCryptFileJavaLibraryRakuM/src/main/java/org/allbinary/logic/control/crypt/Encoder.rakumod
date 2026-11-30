# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt
use v6.d;
need JR;
need java::lang::Object;
my $jci_Encoder;

class org::allbinary::logic::control::crypt::Encoder is java::lang::Object {

    submethod TWEAK() { $jci_Encoder or org::allbinary::logic::control::crypt::Encoder.jclinit; }

    method jclinit() {
        return if $jci_Encoder;
        $jci_Encoder = True;
    }

    method initFields_Encoder() {
        self;
    }
    method jinit_Encoder_0() {
        self.jinit_Object_0();
        self.initFields_Encoder();
        self;
    }
    method encode_1($value is copy) {
        $jci_Encoder or org::allbinary::logic::control::crypt::Encoder.jclinit;
        return Any;
    }
    method decode_1($value is copy) {
        $jci_Encoder or org::allbinary::logic::control::crypt::Encoder.jclinit;
        return Any;
    }
}


JR.register('org::allbinary::logic::control::crypt::Encoder', org::allbinary::logic::control::crypt::Encoder);

