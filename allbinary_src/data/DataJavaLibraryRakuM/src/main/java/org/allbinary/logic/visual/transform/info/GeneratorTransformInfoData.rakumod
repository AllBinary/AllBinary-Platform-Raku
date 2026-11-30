# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeneratorTransformInfoData;
my $jsf_GeneratorTransformInfoData__NAME = 'GENERATOR_TRANSFORM_INFO_NAME';

class org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData is java::lang::Object {

    submethod TWEAK() { $jci_GeneratorTransformInfoData or org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData.jclinit; }

    method jclinit() {
        return if $jci_GeneratorTransformInfoData;
        $jci_GeneratorTransformInfoData = True;
    }
    method jsget_NAME() is rw { $jci_GeneratorTransformInfoData or org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData.jclinit; $jsf_GeneratorTransformInfoData__NAME }

    method initFields_GeneratorTransformInfoData() {
        self;
    }
    method jinit_GeneratorTransformInfoData_0() {
        self.jinit_Object_0();
        self.initFields_GeneratorTransformInfoData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData', org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData);

