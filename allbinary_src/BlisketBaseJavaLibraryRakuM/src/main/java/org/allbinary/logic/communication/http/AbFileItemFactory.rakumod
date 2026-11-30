# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
use v6.d;
need JR;
need java::lang::Object;
need org::apache::commons::fileupload::DefaultFileItemFactory;
my $jci_AbFileItemFactory;

class org::allbinary::logic::communication::http::AbFileItemFactory is org::apache::commons::fileupload::DefaultFileItemFactory {

    submethod TWEAK() { $jci_AbFileItemFactory or org::allbinary::logic::communication::http::AbFileItemFactory.jclinit; }

    method jclinit() {
        return if $jci_AbFileItemFactory;
        $jci_AbFileItemFactory = True;
        org::apache::commons::fileupload::DefaultFileItemFactory.jclinit;
    }

    method initFields_AbFileItemFactory() {
        self;
    }
    method jinit_AbFileItemFactory_0() {
        self.jinit_DefaultFileItemFactory_0();
        self.initFields_AbFileItemFactory();
        self;
    }
}


JR.register('org::allbinary::logic::communication::http::AbFileItemFactory', org::allbinary::logic::communication::http::AbFileItemFactory);

