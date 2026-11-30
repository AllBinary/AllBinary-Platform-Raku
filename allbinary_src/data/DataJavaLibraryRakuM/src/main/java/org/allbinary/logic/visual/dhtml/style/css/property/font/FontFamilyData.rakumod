# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property.font
use v6.d;
need JR;
need java::lang::Object;
my $jci_FontFamilyData;
my $jsf_FontFamilyData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_VALUE is rw = Any;

    submethod TWEAK() { $jci_FontFamilyData or org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData.jclinit; }

    method jclinit() {
        return if $jci_FontFamilyData;
        $jci_FontFamilyData = True;
        $jsf_FontFamilyData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData').new.jinit_FontFamilyData_0();
    }
    method jsget_instance() is rw { $jci_FontFamilyData or org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData.jclinit; $jsf_FontFamilyData__instance }

    method initFields_FontFamilyData() {
        $!jf_NAME = 'FONT_FAMILY_NAME';
        $!jf_VALUE = 'font-family';
        self;
    }
    method getInstance_0() {
        $jci_FontFamilyData or org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData.jclinit;
        return $jsf_FontFamilyData__instance;
    }
    method jinit_FontFamilyData_0() {
        self.jinit_Object_0();
        self.initFields_FontFamilyData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData', org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData);

