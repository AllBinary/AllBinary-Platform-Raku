# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbCrypt;

class org::allbinary::logic::control::crypt::jcehelper::AbCrypt is java::lang::Object {

    submethod TWEAK() { $jci_AbCrypt or org::allbinary::logic::control::crypt::jcehelper::AbCrypt.jclinit; }

    method jclinit() {
        return if $jci_AbCrypt;
        $jci_AbCrypt = True;
    }

    method initFields_AbCrypt() {
        self;
    }
    method jinit_AbCrypt_2($algorithm is copy, $key is copy) {
        self.jinit_Object_0();
        self.initFields_AbCrypt();
        self;
    }
    method encrypt_1($array is copy) {
        return Any;
    }
    method decrypt_1($array is copy) {
        return Any;
    }
    method mutilate_1($array is copy) {
        return Any;
    }
}


JR.register('org::allbinary::logic::control::crypt::jcehelper::AbCrypt', org::allbinary::logic::control::crypt::jcehelper::AbCrypt);

