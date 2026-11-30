# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput;
my $jci_HtmlLengthInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput is org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput {
    has $.jf_MAXLENGTH is rw = Any;
    has $.jf_SIZE is rw = Any;
    has $.jf_length is rw = Any;
    has $.jf_size is rw = Any;

    submethod TWEAK() { $jci_HtmlLengthInput or org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlLengthInput;
        $jci_HtmlLengthInput = True;
        org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput.jclinit;
    }

    method initFields_HtmlLengthInput() {
        $!jf_MAXLENGTH = 'MAXLENGTH';
        $!jf_SIZE = 'SIZE';
        self;
    }
    method jinit_HtmlLengthInput_5($before is copy, $type is copy, $name is copy, $value is copy, $after is copy) {
        self.jinit_HtmlValueInput_5($before, $type, $name, $value, $after);
        self.initFields_HtmlLengthInput();
        self;
    }
    method setMaxLength_1($length is copy) {
        self.elems = JR.newString($length.toString_0());
        self.addAttribute_2($!jf_MAXLENGTH, self.elems);
    }
    method setSize_1($size is copy) {
        $!jf_size = JR.newString($size.toString_0());
        self.addAttribute_2($!jf_MAXLENGTH, $!jf_size);
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput', org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput);

