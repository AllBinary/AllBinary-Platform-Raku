# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput;
my $jci_HtmlPasswordInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlPasswordInput is org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput {

    submethod TWEAK() { $jci_HtmlPasswordInput or org::allbinary::logic::visual::dhtml::html::input::HtmlPasswordInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlPasswordInput;
        $jci_HtmlPasswordInput = True;
        org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput.jclinit;
    }

    method initFields_HtmlPasswordInput() {
        self;
    }
    method jinit_HtmlPasswordInput_4($before is copy, $name is copy, $value is copy, $after is copy) {
        self.jinit_HtmlLengthInput_5($before, JR.c('org::allbinary::logic::visual::dhtml::html::input::HtmlInputData').getInstance_0().jf_PASSWORD, $name, $value, $after);
        self.initFields_HtmlPasswordInput();
        self.setSize_1(32);
        self.setMaxLength_1(128);
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlPasswordInput', org::allbinary::logic::visual::dhtml::html::input::HtmlPasswordInput);

