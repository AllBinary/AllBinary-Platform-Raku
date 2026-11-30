# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput;
my $jci_HtmlTextInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlTextInput is org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput {

    submethod TWEAK() { $jci_HtmlTextInput or org::allbinary::logic::visual::dhtml::html::input::HtmlTextInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlTextInput;
        $jci_HtmlTextInput = True;
        org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput.jclinit;
    }

    method initFields_HtmlTextInput() {
        self;
    }
    method jinit_HtmlTextInput_4($before is copy, $name is copy, $value is copy, $after is copy) {
        self.jinit_HtmlLengthInput_5($before, JR.c('org::allbinary::logic::visual::dhtml::html::input::HtmlInputData').getInstance_0().jf_TEXT, $name, $value, $after);
        self.initFields_HtmlTextInput();
        self.setSize_1(19);
        self.setMaxLength_1(60);
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlTextInput', org::allbinary::logic::visual::dhtml::html::input::HtmlTextInput);

