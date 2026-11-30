# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlCheckBoxInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlCheckBoxInput is java::lang::Object {

    submethod TWEAK() { $jci_HtmlCheckBoxInput or org::allbinary::logic::visual::dhtml::html::input::HtmlCheckBoxInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlCheckBoxInput;
        $jci_HtmlCheckBoxInput = True;
    }

    method initFields_HtmlCheckBoxInput() {
        self;
    }
    method jinit_HtmlCheckBoxInput_0() {
        self.jinit_Object_0();
        self.initFields_HtmlCheckBoxInput();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlCheckBoxInput', org::allbinary::logic::visual::dhtml::html::input::HtmlCheckBoxInput);

