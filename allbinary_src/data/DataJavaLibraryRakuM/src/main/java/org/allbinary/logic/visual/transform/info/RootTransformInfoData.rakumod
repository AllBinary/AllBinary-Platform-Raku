# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_RootTransformInfoData;
my $jsf_RootTransformInfoData__NAME = 'ROOT_TRANSFORM_INFO_NAME';

class org::allbinary::logic::visual::transform::info::RootTransformInfoData is java::lang::Object {

    submethod TWEAK() { $jci_RootTransformInfoData or org::allbinary::logic::visual::transform::info::RootTransformInfoData.jclinit; }

    method jclinit() {
        return if $jci_RootTransformInfoData;
        $jci_RootTransformInfoData = True;
    }
    method jsget_NAME() is rw { $jci_RootTransformInfoData or org::allbinary::logic::visual::transform::info::RootTransformInfoData.jclinit; $jsf_RootTransformInfoData__NAME }

    method initFields_RootTransformInfoData() {
        self;
    }
    method jinit_RootTransformInfoData_0() {
        self.jinit_Object_0();
        self.initFields_RootTransformInfoData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::RootTransformInfoData', org::allbinary::logic::visual::transform::info::RootTransformInfoData);

