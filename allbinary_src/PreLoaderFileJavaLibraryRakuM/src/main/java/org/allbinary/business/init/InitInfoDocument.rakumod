# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitInfoDocument;

class org::allbinary::business::init::InitInfoDocument is java::lang::Object {
    has $.jf_initInfoDocument is rw = Any;

    submethod TWEAK() { $jci_InitInfoDocument or org::allbinary::business::init::InitInfoDocument.jclinit; }

    method jclinit() {
        return if $jci_InitInfoDocument;
        $jci_InitInfoDocument = True;
    }

    method initFields_InitInfoDocument() {
        self;
    }
    method jinit_InitInfoDocument_0() {
        self.jinit_Object_0();
        self.initFields_InitInfoDocument();
        self;
    }
}


JR.register('org::allbinary::business::init::InitInfoDocument', org::allbinary::business::init::InitInfoDocument);

