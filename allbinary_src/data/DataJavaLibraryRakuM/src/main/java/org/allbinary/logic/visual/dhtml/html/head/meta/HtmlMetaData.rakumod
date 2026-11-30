# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlMetaData;
my $jsf_HtmlMetaData__instance = Any;

class org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_LABEL is rw = Any;
    has $.jf_VALUE is rw = Any;

    submethod TWEAK() { $jci_HtmlMetaData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData.jclinit; }

    method jclinit() {
        return if $jci_HtmlMetaData;
        $jci_HtmlMetaData = True;
        $jsf_HtmlMetaData__instance = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData').new.jinit_HtmlMetaData_0();
    }
    method jsget_instance() is rw { $jci_HtmlMetaData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData.jclinit; $jsf_HtmlMetaData__instance }

    method initFields_HtmlMetaData() {
        $!jf_NAME = 'HTMLMETA_NAME';
        $!jf_LABEL = 'HTMLMETA_LABEL';
        $!jf_VALUE = 'meta';
        self;
    }
    method jinit_HtmlMetaData_0() {
        self.jinit_Object_0();
        self.initFields_HtmlMetaData();
        self;
    }
    method getInstance_0() {
        $jci_HtmlMetaData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData.jclinit;
        return $jsf_HtmlMetaData__instance;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData', org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData);

