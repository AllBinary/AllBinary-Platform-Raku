# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlHiddenInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlHiddenInput is java::lang::Object {

    submethod TWEAK() { $jci_HtmlHiddenInput or org::allbinary::logic::visual::dhtml::html::input::HtmlHiddenInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlHiddenInput;
        $jci_HtmlHiddenInput = True;
    }

    method initFields_HtmlHiddenInput() {
        self;
    }
    method jinit_HtmlHiddenInput_0() {
        self.jinit_Object_0();
        self.initFields_HtmlHiddenInput();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlHiddenInput', org::allbinary::logic::visual::dhtml::html::input::HtmlHiddenInput);

