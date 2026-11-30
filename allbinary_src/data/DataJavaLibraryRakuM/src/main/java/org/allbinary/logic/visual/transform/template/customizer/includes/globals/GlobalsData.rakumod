# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_GlobalsData;
my $jsf_GlobalsData__NAME = 'GLOBALS_NAME';

class org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsData is java::lang::Object {

    submethod TWEAK() { $jci_GlobalsData or org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsData.jclinit; }

    method jclinit() {
        return if $jci_GlobalsData;
        $jci_GlobalsData = True;
    }
    method jsget_NAME() is rw { $jci_GlobalsData or org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsData.jclinit; $jsf_GlobalsData__NAME }

    method initFields_GlobalsData() {
        self;
    }
    method jinit_GlobalsData_0() {
        self.jinit_Object_0();
        self.initFields_GlobalsData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsData', org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsData);

