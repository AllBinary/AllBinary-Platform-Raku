# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput;
my $jci_HtmlRadioInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlRadioInput is org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput {
    has $.jf_CHECKED is rw = Any;

    submethod TWEAK() { $jci_HtmlRadioInput or org::allbinary::logic::visual::dhtml::html::input::HtmlRadioInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlRadioInput;
        $jci_HtmlRadioInput = True;
        org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput.jclinit;
    }

    method initFields_HtmlRadioInput() {
        $!jf_CHECKED = 'checked';
        self;
    }
    method jinit_HtmlRadioInput_4($before is copy, $name is copy, $value is copy, $after is copy) {
        self.jinit_HtmlValueInput_5($before, JR.c('org::allbinary::logic::visual::dhtml::html::input::HtmlInputData').getInstance_0().jf_RADIO, $name, $value, $after);
        self.initFields_HtmlRadioInput();
        self;
    }
    method setSelected_0() {
        self.org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput::addAttribute_2($!jf_CHECKED, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE_STRING);
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlRadioInput', org::allbinary::logic::visual::dhtml::html::input::HtmlRadioInput);

