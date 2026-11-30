# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlMetaAttributesData;
my $jsf_HtmlMetaAttributesData__instance = Any;

class org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributesData is java::lang::Object {
    has $.jf_NAME_VALUE is rw = Any;
    has $.jf_HTTP_EQUIV_VALUE is rw = Any;

    submethod TWEAK() { $jci_HtmlMetaAttributesData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributesData.jclinit; }

    method jclinit() {
        return if $jci_HtmlMetaAttributesData;
        $jci_HtmlMetaAttributesData = True;
        $jsf_HtmlMetaAttributesData__instance = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributesData').new.jinit_HtmlMetaAttributesData_0();
    }
    method jsget_instance() is rw { $jci_HtmlMetaAttributesData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributesData.jclinit; $jsf_HtmlMetaAttributesData__instance }

    method initFields_HtmlMetaAttributesData() {
        $!jf_NAME_VALUE = 'name';
        $!jf_HTTP_EQUIV_VALUE = 'http-equiv';
        self;
    }
    method getInstance_0() {
        $jci_HtmlMetaAttributesData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributesData.jclinit;
        return $jsf_HtmlMetaAttributesData__instance;
    }
    method jinit_HtmlMetaAttributesData_0() {
        self.jinit_Object_0();
        self.initFields_HtmlMetaAttributesData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributesData', org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributesData);

