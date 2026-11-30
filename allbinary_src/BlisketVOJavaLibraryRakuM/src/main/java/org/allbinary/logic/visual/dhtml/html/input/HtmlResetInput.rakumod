# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlResetInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlResetInput is java::lang::Object {

    submethod TWEAK() { $jci_HtmlResetInput or org::allbinary::logic::visual::dhtml::html::input::HtmlResetInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlResetInput;
        $jci_HtmlResetInput = True;
    }

    method initFields_HtmlResetInput() {
        self;
    }
    method jinit_HtmlResetInput_0() {
        self.jinit_Object_0();
        self.initFields_HtmlResetInput();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlResetInput', org::allbinary::logic::visual::dhtml::html::input::HtmlResetInput);

