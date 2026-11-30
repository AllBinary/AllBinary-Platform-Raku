# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::crypt::jcehelper::CryptInterface;
my $jci_NoCrypt;

class org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt is java::lang::Object does org::allbinary::init::crypt::jcehelper::CryptInterface {

    submethod TWEAK() { $jci_NoCrypt or org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt.jclinit; }

    method jclinit() {
        return if $jci_NoCrypt;
        $jci_NoCrypt = True;
    }

    method initFields_NoCrypt() {
        self;
    }

    method jinit_NoCrypt_0() {
        self.jinit_Object_0();
        self.initFields_NoCrypt();
        self;
    }
    method encrypt_1($array is copy) {
        return $array;
    }
    method decrypt_1($array is copy) {
        return $array;
    }
}


JR.register('org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt', org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt);

