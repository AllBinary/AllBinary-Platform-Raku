# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style
use v6.d;
need JR;
need java::lang::Object;
my $jci_StyleData;
my $jsf_StyleData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::StyleData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_NAMEMAXLEN is rw = 0;

    submethod TWEAK() { $jci_StyleData or org::allbinary::logic::visual::dhtml::style::StyleData.jclinit; }

    method jclinit() {
        return if $jci_StyleData;
        $jci_StyleData = True;
        $jsf_StyleData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::StyleData').new.jinit_StyleData_0();
    }
    method jsget_instance() is rw { $jci_StyleData or org::allbinary::logic::visual::dhtml::style::StyleData.jclinit; $jsf_StyleData__instance }

    method initFields_StyleData() {
        $!jf_NAME = 'STYLE_NAME';
        $!jf_NAMEMAXLEN = 255;
        self;
    }
    method getInstance_0() {
        $jci_StyleData or org::allbinary::logic::visual::dhtml::style::StyleData.jclinit;
        return $jsf_StyleData__instance;
    }
    method jinit_StyleData_0() {
        self.jinit_Object_0();
        self.initFields_StyleData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::StyleData', org::allbinary::logic::visual::dhtml::style::StyleData);

