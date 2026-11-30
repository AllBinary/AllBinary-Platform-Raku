# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorsData;
my $jsf_ColorsData__instance = Any;

class org::allbinary::logic::visual::dhtml::style::color::ColorsData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_ColorsData or org::allbinary::logic::visual::dhtml::style::color::ColorsData.jclinit; }

    method jclinit() {
        return if $jci_ColorsData;
        $jci_ColorsData = True;
        $jsf_ColorsData__instance = JR.c('org::allbinary::logic::visual::dhtml::style::color::ColorsData').new.jinit_ColorsData_0();
    }
    method jsget_instance() is rw { $jci_ColorsData or org::allbinary::logic::visual::dhtml::style::color::ColorsData.jclinit; $jsf_ColorsData__instance }

    method initFields_ColorsData() {
        $!jf_NAME = 'COLORS_NAME';
        self;
    }
    method getInstance_0() {
        $jci_ColorsData or org::allbinary::logic::visual::dhtml::style::color::ColorsData.jclinit;
        return $jsf_ColorsData__instance;
    }
    method jinit_ColorsData_0() {
        self.jinit_Object_0();
        self.initFields_ColorsData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::color::ColorsData', org::allbinary::logic::visual::dhtml::style::color::ColorsData);

