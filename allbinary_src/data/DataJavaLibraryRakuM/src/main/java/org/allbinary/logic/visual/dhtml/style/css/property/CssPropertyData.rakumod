# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
use v6.d;
need JR;
need java::lang::Object;
my $jci_CssPropertyData;
my $jsf_CssPropertyData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_VALUES is rw = Any;

    submethod TWEAK() { $jci_CssPropertyData or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData.jclinit; }

    method jclinit() {
        return if $jci_CssPropertyData;
        $jci_CssPropertyData = True;
        $jsf_CssPropertyData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData').new.jinit_CssPropertyData_0();
    }
    method jsget_instance() is rw { $jci_CssPropertyData or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData.jclinit; $jsf_CssPropertyData__instance }

    method initFields_CssPropertyData() {
        $!jf_NAME = 'CSS_PROPERTY_NAME';
        $!jf_VALUES = 'CSS_PROPERTY_VALUES';
        self;
    }
    method getInstance_0() {
        $jci_CssPropertyData or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData.jclinit;
        return $jsf_CssPropertyData__instance;
    }
    method jinit_CssPropertyData_0() {
        self.jinit_Object_0();
        self.initFields_CssPropertyData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData', org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData);

