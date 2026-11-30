# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property.color.background
use v6.d;
need JR;
need java::lang::Object;
my $jci_BackgroundColorData;
my $jsf_BackgroundColorData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::css::property::color::background::BackgroundColorData is java::lang::Object {
    has $.jf_VALUE is rw = Any;

    submethod TWEAK() { $jci_BackgroundColorData or org::allbinary::logic::visual::dhtml::style::css::property::color::background::BackgroundColorData.jclinit; }

    method jclinit() {
        return if $jci_BackgroundColorData;
        $jci_BackgroundColorData = True;
        $jsf_BackgroundColorData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::color::background::BackgroundColorData').new.jinit_BackgroundColorData_0();
    }
    method jsget_instance() is rw { $jci_BackgroundColorData or org::allbinary::logic::visual::dhtml::style::css::property::color::background::BackgroundColorData.jclinit; $jsf_BackgroundColorData__instance }

    method initFields_BackgroundColorData() {
        $!jf_VALUE = 'background-color';
        self;
    }
    method getInstance_0() {
        $jci_BackgroundColorData or org::allbinary::logic::visual::dhtml::style::css::property::color::background::BackgroundColorData.jclinit;
        return $jsf_BackgroundColorData__instance;
    }
    method jinit_BackgroundColorData_0() {
        self.jinit_Object_0();
        self.initFields_BackgroundColorData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::color::background::BackgroundColorData', org::allbinary::logic::visual::dhtml::style::css::property::color::background::BackgroundColorData);

