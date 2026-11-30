# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_CryptFileReader;

class org::allbinary::logic::control::crypt::file::CryptFileReader is java::lang::Object {

    submethod TWEAK() { $jci_CryptFileReader or org::allbinary::logic::control::crypt::file::CryptFileReader.jclinit; }

    method jclinit() {
        return if $jci_CryptFileReader;
        $jci_CryptFileReader = True;
    }

    method initFields_CryptFileReader() {
        self;
    }
    method jinit_CryptFileReader_2($decryptedExtension is copy, $encryptedExtension is copy) {
        self.jinit_Object_0();
        self.initFields_CryptFileReader();
        self;
    }
    method get_1($fileAbPath is copy) {
        return Any;
    }
    method getInputStream_1($fileAbPath is copy) {
        return Any;
    }
}


JR.register('org::allbinary::logic::control::crypt::file::CryptFileReader', org::allbinary::logic::control::crypt::file::CryptFileReader);

