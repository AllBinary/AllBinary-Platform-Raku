# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt
use v6.d;
need JR;
need java::lang::Object;
my $jci_SuperCrypt;
my $jsf_SuperCrypt__KEYMAX = 0;

class org::allbinary::logic::control::crypt::SuperCrypt is java::lang::Object {

    submethod TWEAK() { $jci_SuperCrypt or org::allbinary::logic::control::crypt::SuperCrypt.jclinit; }

    method jclinit() {
        return if $jci_SuperCrypt;
        $jci_SuperCrypt = True;
    }
    method jsget_KEYMAX() is rw { $jci_SuperCrypt or org::allbinary::logic::control::crypt::SuperCrypt.jclinit; $jsf_SuperCrypt__KEYMAX }

    method initFields_SuperCrypt() {
        self;
    }
    method jinit_SuperCrypt_1($key is copy) {
        self.jinit_Object_0();
        self.initFields_SuperCrypt();
        self;
    }
    method encrypt_1($value is copy) {
        return Any;
    }
    method decrypt_1($value is copy) {
        return Any;
    }
}


JR.register('org::allbinary::logic::control::crypt::SuperCrypt', org::allbinary::logic::control::crypt::SuperCrypt);

