# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScrollSelectionFormNoneFactory;

class org::allbinary::graphics::form::ScrollSelectionFormNoneFactory is java::lang::Object {

    submethod TWEAK() { $jci_ScrollSelectionFormNoneFactory or org::allbinary::graphics::form::ScrollSelectionFormNoneFactory.jclinit; }

    method jclinit() {
        return if $jci_ScrollSelectionFormNoneFactory;
        $jci_ScrollSelectionFormNoneFactory = True;
    }

    method initFields_ScrollSelectionFormNoneFactory() {
        self;
    }

    method jinit_ScrollSelectionFormNoneFactory_0() {
        self.jinit_Object_0();
        self.initFields_ScrollSelectionFormNoneFactory();
        self;
    }
    method getInstance_0() {
        $jci_ScrollSelectionFormNoneFactory or org::allbinary::graphics::form::ScrollSelectionFormNoneFactory.jclinit;
        return JR.c('org::allbinary::graphics::form::ScrollSelectionForm').getNullScrollSelectionFormHorizontal_0();
    }
}


JR.register('org::allbinary::graphics::form::ScrollSelectionFormNoneFactory', org::allbinary::graphics::form::ScrollSelectionFormNoneFactory);

