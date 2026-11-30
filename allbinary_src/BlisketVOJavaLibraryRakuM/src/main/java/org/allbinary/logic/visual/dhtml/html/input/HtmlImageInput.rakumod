# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlImageInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlImageInput is java::lang::Object {

    submethod TWEAK() { $jci_HtmlImageInput or org::allbinary::logic::visual::dhtml::html::input::HtmlImageInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlImageInput;
        $jci_HtmlImageInput = True;
    }

    method initFields_HtmlImageInput() {
        self;
    }
    method jinit_HtmlImageInput_0() {
        self.jinit_Object_0();
        self.initFields_HtmlImageInput();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlImageInput', org::allbinary::logic::visual::dhtml::html::input::HtmlImageInput);

