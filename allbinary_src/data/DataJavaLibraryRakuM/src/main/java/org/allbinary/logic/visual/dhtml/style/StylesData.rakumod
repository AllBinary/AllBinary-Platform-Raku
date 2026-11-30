# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style
use v6.d;
need JR;
need java::lang::Object;
my $jci_StylesData;
my $jsf_StylesData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::StylesData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_StylesData or org::allbinary::logic::visual::dhtml::style::StylesData.jclinit; }

    method jclinit() {
        return if $jci_StylesData;
        $jci_StylesData = True;
        $jsf_StylesData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::StylesData').new.jinit_StylesData_0();
    }
    method jsget_instance() is rw { $jci_StylesData or org::allbinary::logic::visual::dhtml::style::StylesData.jclinit; $jsf_StylesData__instance }

    method initFields_StylesData() {
        $!jf_NAME = 'STYLES_NAME';
        self;
    }
    method getInstance_0() {
        $jci_StylesData or org::allbinary::logic::visual::dhtml::style::StylesData.jclinit;
        return $jsf_StylesData__instance;
    }
    method jinit_StylesData_0() {
        self.jinit_Object_0();
        self.initFields_StylesData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::StylesData', org::allbinary::logic::visual::dhtml::style::StylesData);

