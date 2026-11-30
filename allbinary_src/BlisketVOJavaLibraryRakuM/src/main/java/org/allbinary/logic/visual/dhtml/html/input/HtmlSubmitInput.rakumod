# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput;
my $jci_HtmlSubmitInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlSubmitInput is org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput {

    submethod TWEAK() { $jci_HtmlSubmitInput or org::allbinary::logic::visual::dhtml::html::input::HtmlSubmitInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlSubmitInput;
        $jci_HtmlSubmitInput = True;
        org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput.jclinit;
    }

    method initFields_HtmlSubmitInput() {
        self;
    }
    method jinit_HtmlSubmitInput_4($before is copy, $name is copy, $value is copy, $after is copy) {
        self.jinit_HtmlValueInput_5($before, JR.c('org::allbinary::logic::visual::dhtml::html::input::HtmlInputData').getInstance_0().jf_SUBMIT, $name, $value, $after);
        self.initFields_HtmlSubmitInput();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlSubmitInput', org::allbinary::logic::visual::dhtml::html::input::HtmlSubmitInput);

