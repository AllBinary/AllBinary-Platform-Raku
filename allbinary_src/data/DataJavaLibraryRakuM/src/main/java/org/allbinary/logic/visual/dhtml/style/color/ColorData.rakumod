# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorData;
my $jsf_ColorData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::color::ColorData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_ColorData or org::allbinary::logic::visual::dhtml::style::color::ColorData.jclinit; }

    method jclinit() {
        return if $jci_ColorData;
        $jci_ColorData = True;
        $jsf_ColorData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::color::ColorData').new.jinit_ColorData_0();
    }
    method jsget_instance() is rw { $jci_ColorData or org::allbinary::logic::visual::dhtml::style::color::ColorData.jclinit; $jsf_ColorData__instance }

    method initFields_ColorData() {
        $!jf_NAME = 'COLOR_NAME';
        self;
    }
    method getInstance_0() {
        $jci_ColorData or org::allbinary::logic::visual::dhtml::style::color::ColorData.jclinit;
        return $jsf_ColorData__instance;
    }
    method jinit_ColorData_0() {
        self.jinit_Object_0();
        self.initFields_ColorData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::color::ColorData', org::allbinary::logic::visual::dhtml::style::color::ColorData);

