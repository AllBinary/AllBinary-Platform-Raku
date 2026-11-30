# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
use v6.d;
need JR;
need java::lang::Object;
my $jci_CssPropertyValueData;
my $jsf_CssPropertyValueData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_CssPropertyValueData or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData.jclinit; }

    method jclinit() {
        return if $jci_CssPropertyValueData;
        $jci_CssPropertyValueData = True;
        $jsf_CssPropertyValueData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData').new.jinit_CssPropertyValueData_0();
    }
    method jsget_instance() is rw { $jci_CssPropertyValueData or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData.jclinit; $jsf_CssPropertyValueData__instance }

    method initFields_CssPropertyValueData() {
        $!jf_NAME = 'CSS_PROPERTY_VALUE';
        self;
    }
    method getInstance_0() {
        $jci_CssPropertyValueData or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData.jclinit;
        return $jsf_CssPropertyValueData__instance;
    }
    method jinit_CssPropertyValueData_0() {
        self.jinit_Object_0();
        self.initFields_CssPropertyValueData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData', org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData);

