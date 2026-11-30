# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlMetasData;
my $jsf_HtmlMetasData__instance = Any;

class org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_HtmlMetasData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData.jclinit; }

    method jclinit() {
        return if $jci_HtmlMetasData;
        $jci_HtmlMetasData = True;
        $jsf_HtmlMetasData__instance = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData').new.jinit_HtmlMetasData_0();
    }
    method jsget_instance() is rw { $jci_HtmlMetasData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData.jclinit; $jsf_HtmlMetasData__instance }

    method initFields_HtmlMetasData() {
        $!jf_NAME = 'HTMLMETAS_NAME';
        self;
    }
    method jinit_HtmlMetasData_0() {
        self.jinit_Object_0();
        self.initFields_HtmlMetasData();
        self;
    }
    method getInstance_0() {
        $jci_HtmlMetasData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData.jclinit;
        return $jsf_HtmlMetasData__instance;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData', org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData);

