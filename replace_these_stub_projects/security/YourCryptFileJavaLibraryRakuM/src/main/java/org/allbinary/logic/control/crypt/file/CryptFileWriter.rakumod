# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_CryptFileWriter;

class org::allbinary::logic::control::crypt::file::CryptFileWriter is java::lang::Object {

    submethod TWEAK() { $jci_CryptFileWriter or org::allbinary::logic::control::crypt::file::CryptFileWriter.jclinit; }

    method jclinit() {
        return if $jci_CryptFileWriter;
        $jci_CryptFileWriter = True;
    }

    method initFields_CryptFileWriter() {
        self;
    }
    method jinit_CryptFileWriter_2($decryptedExtension is copy, $encryptedExtension is copy) {
        self.jinit_Object_0();
        self.initFields_CryptFileWriter();
        self;
    }
    method write_2($fileAbPath is copy, $document is copy) {
    }
}


JR.register('org::allbinary::logic::control::crypt::file::CryptFileWriter', org::allbinary::logic::control::crypt::file::CryptFileWriter);

