# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
use v6.d;
need JR;
need java::lang::Object;
my $jci_HeadingData;
my $jsf_HeadingData__NAME = 'HEADER_NAME';

class org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingData is java::lang::Object {

    submethod TWEAK() { $jci_HeadingData or org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingData.jclinit; }

    method jclinit() {
        return if $jci_HeadingData;
        $jci_HeadingData = True;
    }
    method jsget_NAME() is rw { $jci_HeadingData or org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingData.jclinit; $jsf_HeadingData__NAME }

    method initFields_HeadingData() {
        self;
    }
    method jinit_HeadingData_0() {
        self.jinit_Object_0();
        self.initFields_HeadingData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingData', org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingData);

