# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlMetaAttributeValuesData;
my $jsf_HtmlMetaAttributeValuesData__instance = Any;

class org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData is java::lang::Object {
    has $.jf_ABSTRACT is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;
    has $.jf_KEYWORDS is rw = Any;

    submethod TWEAK() { $jci_HtmlMetaAttributeValuesData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData.jclinit; }

    method jclinit() {
        return if $jci_HtmlMetaAttributeValuesData;
        $jci_HtmlMetaAttributeValuesData = True;
        $jsf_HtmlMetaAttributeValuesData__instance = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData').new.jinit_HtmlMetaAttributeValuesData_0();
    }
    method jsget_instance() is rw { $jci_HtmlMetaAttributeValuesData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData.jclinit; $jsf_HtmlMetaAttributeValuesData__instance }

    method initFields_HtmlMetaAttributeValuesData() {
        $!jf_ABSTRACT = 'abstract';
        $!jf_DESCRIPTION = 'description';
        $!jf_KEYWORDS = 'keywords';
        self;
    }
    method getInstance_0() {
        $jci_HtmlMetaAttributeValuesData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData.jclinit;
        return $jsf_HtmlMetaAttributeValuesData__instance;
    }
    method jinit_HtmlMetaAttributeValuesData_0() {
        self.jinit_Object_0();
        self.initFields_HtmlMetaAttributeValuesData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData', org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData);

