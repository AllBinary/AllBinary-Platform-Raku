# Generated Code Do Not Modify
# package org.allbinary.init.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
my $jci_CryptInterface;

role org::allbinary::init::crypt::jcehelper::CryptInterface {
}

class org::allbinary::init::crypt::jcehelper::CryptInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CryptInterface;
        $jci_CryptInterface = True;
    }
    
    
}


JR.register('org::allbinary::init::crypt::jcehelper::CryptInterface', org::allbinary::init::crypt::jcehelper::CryptInterface);
JR.register('org::allbinary::init::crypt::jcehelper::CryptInterface_jstatics', org::allbinary::init::crypt::jcehelper::CryptInterface_jstatics);
#jdeclare: encrypt_1 decrypt_1

