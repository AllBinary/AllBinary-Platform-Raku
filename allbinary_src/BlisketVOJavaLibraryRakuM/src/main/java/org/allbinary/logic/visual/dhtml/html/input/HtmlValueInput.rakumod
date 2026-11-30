# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::input::HtmlInput;
my $jci_HtmlValueInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput is org::allbinary::logic::visual::dhtml::html::input::HtmlInput {
    has $.jf_value is rw = Any;
    has $.jf_VALUE is rw = Any;

    submethod TWEAK() { $jci_HtmlValueInput or org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlValueInput;
        $jci_HtmlValueInput = True;
        org::allbinary::logic::visual::dhtml::html::input::HtmlInput.jclinit;
    }

    method initFields_HtmlValueInput() {
        $!jf_VALUE = 'VALUE';
        self;
    }
    method jinit_HtmlValueInput_5($before is copy, $type is copy, $name is copy, $value is copy, $after is copy) {
        self.jinit_HtmlInput_4($before, $type, $name, $after);
        self.initFields_HtmlValueInput();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_value = $stringUtil.jf_EMPTY_STRING;
        self.addAttribute_2($!jf_VALUE, $value);
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput', org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput);

