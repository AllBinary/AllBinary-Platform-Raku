# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.name
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlNameMathData;
my $jsf_HtmlNameMathData__instance = Any;

class org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData is java::lang::Object {
    has $.jf_EQUALS is rw = Any;
    has $.jf_PLUS is rw = Any;
    has $.jf_MINUS is rw = Any;
    has $.jf_DIVIDE is rw = Any;
    has $.jf_MULTIPLY is rw = Any;

    submethod TWEAK() { $jci_HtmlNameMathData or org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData.jclinit; }

    method jclinit() {
        return if $jci_HtmlNameMathData;
        $jci_HtmlNameMathData = True;
        $jsf_HtmlNameMathData__instance = JR.c('org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData').new.jinit_HtmlNameMathData_0();
    }
    method jsget_instance() is rw { $jci_HtmlNameMathData or org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData.jclinit; $jsf_HtmlNameMathData__instance }

    method initFields_HtmlNameMathData() {
        $!jf_EQUALS = '_EQUALS_';
        $!jf_PLUS = '_PLUS_';
        $!jf_MINUS = '_MINUS_';
        $!jf_DIVIDE = '_DIVIDE_';
        $!jf_MULTIPLY = '_MULTIPLY_';
        self;
    }
    method getInstance_0() {
        $jci_HtmlNameMathData or org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData.jclinit;
        return $jsf_HtmlNameMathData__instance;
    }
    method jinit_HtmlNameMathData_0() {
        self.jinit_Object_0();
        self.initFields_HtmlNameMathData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData', org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData);

