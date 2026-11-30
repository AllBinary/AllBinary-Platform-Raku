# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomizerTransformInfoData;
my $jsf_CustomizerTransformInfoData__NAME = 'CUSTOMIZER_TRANSFORM_INFO_NAME';

class org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData is java::lang::Object {

    submethod TWEAK() { $jci_CustomizerTransformInfoData or org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData.jclinit; }

    method jclinit() {
        return if $jci_CustomizerTransformInfoData;
        $jci_CustomizerTransformInfoData = True;
    }
    method jsget_NAME() is rw { $jci_CustomizerTransformInfoData or org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData.jclinit; $jsf_CustomizerTransformInfoData__NAME }

    method initFields_CustomizerTransformInfoData() {
        self;
    }
    method jinit_CustomizerTransformInfoData_0() {
        self.jinit_Object_0();
        self.initFields_CustomizerTransformInfoData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData', org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData);

