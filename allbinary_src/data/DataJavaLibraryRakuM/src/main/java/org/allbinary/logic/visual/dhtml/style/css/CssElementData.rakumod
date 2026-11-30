# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css
use v6.d;
need JR;
need java::lang::Object;
my $jci_CssElementData;
my $jsf_CssElementData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::css::CssElementData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_CssElementData or org::allbinary::logic::visual::dhtml::style::css::CssElementData.jclinit; }

    method jclinit() {
        return if $jci_CssElementData;
        $jci_CssElementData = True;
        $jsf_CssElementData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::css::CssElementData').new.jinit_CssElementData_0();
    }
    method jsget_instance() is rw { $jci_CssElementData or org::allbinary::logic::visual::dhtml::style::css::CssElementData.jclinit; $jsf_CssElementData__instance }

    method initFields_CssElementData() {
        $!jf_NAME = 'CSS_ELEMENT_NAME';
        self;
    }
    method getInstance_0() {
        $jci_CssElementData or org::allbinary::logic::visual::dhtml::style::css::CssElementData.jclinit;
        return $jsf_CssElementData__instance;
    }
    method jinit_CssElementData_0() {
        self.jinit_Object_0();
        self.initFields_CssElementData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::CssElementData', org::allbinary::logic::visual::dhtml::style::css::CssElementData);

