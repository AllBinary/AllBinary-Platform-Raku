# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlForm;

class org::allbinary::logic::visual::dhtml::html::HtmlForm is java::lang::Object {
    has $.jf_FORMBEGIN is rw = Any;
    has $.jf_END is rw = Any;
    has $.jf_FORMEND is rw = Any;
    has $.jf_ACTION is rw = Any;
    has $.jf_GET is rw = Any;
    has $.jf_POST is rw = Any;
    has $.jf_METHODS is rw = Any;
    has $.jf_METHOD is rw = Any;
    has $.jf_method is rw = Any;
    has $.jf_action is rw = Any;
    has $.jf_inputs is rw = Any;

    submethod TWEAK() { $jci_HtmlForm or org::allbinary::logic::visual::dhtml::html::HtmlForm.jclinit; }

    method jclinit() {
        return if $jci_HtmlForm;
        $jci_HtmlForm = True;
    }

    method initFields_HtmlForm() {
        $!jf_FORMBEGIN = '<form ';
        $!jf_END = '>';
        $!jf_FORMEND = '</form>';
        $!jf_ACTION = "ACTION=\"";
        $!jf_GET = "GET\"";
        $!jf_POST = "POST\"";
        $!jf_METHODS = [$!jf_GET, $!jf_POST,];
        $!jf_METHOD = "METHOD=\"";
        self;
    }
    method jinit_HtmlForm_1($action is copy) {
        self.jinit_Object_0();
        self.initFields_HtmlForm();
        $!jf_action = $action;
        $!jf_inputs = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method setPost_0() {
        $!jf_method = $!jf_POST;
    }
    method setGet_0() {
        $!jf_method = $!jf_GET;
    }
    method addInput_1($htmlInput is copy) {
        $!jf_inputs.add_1($htmlInput);
    }
    method addTable_1($htmlTable is copy) {
        $!jf_inputs.add_1($htmlTable);
    }
    method toString_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $result = $stringUtil.jf_EMPTY_STRING;
        my $inputArray = $!jf_inputs.toArray_0();
        my $inputSize = $inputArray.elems;
        $result = $!jf_FORMBEGIN;
        $result = (JR.str($result) ~ JR.s($!jf_METHOD));
        $result = (JR.str($result) ~ JR.s($!jf_method));
        $result = (JR.str($result) ~ JR.s("\" "));
        $result = (JR.str($result) ~ JR.s($!jf_ACTION));
        $result = (JR.str($result) ~ JR.s($!jf_action));
        $result = (JR.str($result) ~ JR.s("\" "));
        $result = (JR.str($result) ~ JR.s($!jf_END));
        {
            my $i = 0;
            loop (; ($i < $inputSize); JR.inc('INT', $i, 1)) {
            $result = (JR.str($result) ~ JR.s($inputArray[$i].toString_0()));
            $result = (JR.str($result) ~ JR.s(' '));
        }
        }
        $result = (JR.str($result) ~ JR.s($!jf_FORMEND));
        return $result;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::HtmlForm', org::allbinary::logic::visual::dhtml::html::HtmlForm);

