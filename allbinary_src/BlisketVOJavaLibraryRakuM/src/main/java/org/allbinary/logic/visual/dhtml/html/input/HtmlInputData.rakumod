# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlInputData;
my $jsf_HtmlInputData__instance = Any;

class org::allbinary::logic::visual::dhtml::html::input::HtmlInputData is java::lang::Object {
    has $.jf_TEXT is rw = Any;
    has $.jf_RADIO is rw = Any;
    has $.jf_CHECKBOX is rw = Any;
    has $.jf_HIDDEN is rw = Any;
    has $.jf_IMAGE is rw = Any;
    has $.jf_PASSWORD is rw = Any;
    has $.jf_RESET is rw = Any;
    has $.jf_SUBMIT is rw = Any;
    has $.jf_TYPES is rw = Any;

    submethod TWEAK() { $jci_HtmlInputData or org::allbinary::logic::visual::dhtml::html::input::HtmlInputData.jclinit; }

    method jclinit() {
        return if $jci_HtmlInputData;
        $jci_HtmlInputData = True;
        $jsf_HtmlInputData__instance = JR.c('org::allbinary::logic::visual::dhtml::html::input::HtmlInputData').new.jinit_HtmlInputData_0();
    }
    method jsget_instance() is rw { $jci_HtmlInputData or org::allbinary::logic::visual::dhtml::html::input::HtmlInputData.jclinit; $jsf_HtmlInputData__instance }

    method initFields_HtmlInputData() {
        $!jf_TEXT = 'text';
        $!jf_RADIO = 'radio';
        $!jf_CHECKBOX = 'checkbox';
        $!jf_HIDDEN = 'hidden';
        $!jf_IMAGE = 'image';
        $!jf_PASSWORD = 'password';
        $!jf_RESET = 'reset';
        $!jf_SUBMIT = 'submit';
        $!jf_TYPES = [$!jf_TEXT, $!jf_RADIO, $!jf_CHECKBOX, $!jf_HIDDEN, $!jf_IMAGE, $!jf_PASSWORD, $!jf_RADIO, $!jf_RESET, $!jf_SUBMIT,];
        self;
    }

    method jinit_HtmlInputData_0() {
        self.jinit_Object_0();
        self.initFields_HtmlInputData();
        self;
    }
    method getInstance_0() {
        $jci_HtmlInputData or org::allbinary::logic::visual::dhtml::html::input::HtmlInputData.jclinit;
        return $jsf_HtmlInputData__instance;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlInputData', org::allbinary::logic::visual::dhtml::html::input::HtmlInputData);

