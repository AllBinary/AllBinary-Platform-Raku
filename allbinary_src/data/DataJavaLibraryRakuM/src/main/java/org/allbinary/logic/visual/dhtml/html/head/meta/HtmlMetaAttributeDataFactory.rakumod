# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlMetaAttributeDataFactory;
my $jsf_HtmlMetaAttributeDataFactory__instance = Any;

class org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_HTTP_EQUIV is rw = Any;
    has $.jf_CONTENT is rw = Any;

    submethod TWEAK() { $jci_HtmlMetaAttributeDataFactory or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory.jclinit; }

    method jclinit() {
        return if $jci_HtmlMetaAttributeDataFactory;
        $jci_HtmlMetaAttributeDataFactory = True;
        $jsf_HtmlMetaAttributeDataFactory__instance = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory').new.jinit_HtmlMetaAttributeDataFactory_0();
    }
    method jsget_instance() is rw { $jci_HtmlMetaAttributeDataFactory or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory.jclinit; $jsf_HtmlMetaAttributeDataFactory__instance }

    method initFields_HtmlMetaAttributeDataFactory() {
        $!jf_NAME = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData').new.jinit_HtmlMetaAttributeData_2(0, 'HTMLMETA_ATTRIBUTE_NAME');
        $!jf_HTTP_EQUIV = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData').new.jinit_HtmlMetaAttributeData_2(1, 'HTMLMETA_ATTRIBUTE_HTTPEQUIV');
        $!jf_CONTENT = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData').new.jinit_HtmlMetaAttributeData_2(2, 'HTMLMETA_ATTRIBUTE_CONTENT');
        self;
    }
    method getInstance_0() {
        $jci_HtmlMetaAttributeDataFactory or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory.jclinit;
        return $jsf_HtmlMetaAttributeDataFactory__instance;
    }
    method jinit_HtmlMetaAttributeDataFactory_0() {
        self.jinit_Object_0();
        self.initFields_HtmlMetaAttributeDataFactory();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory', org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory);

