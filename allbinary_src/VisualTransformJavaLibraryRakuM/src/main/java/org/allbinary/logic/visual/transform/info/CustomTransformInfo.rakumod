# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfo;
need org::allbinary::logic::visual::transform::info::TransformInfoInterface;
my $jci_CustomTransformInfo;

class org::allbinary::logic::visual::transform::info::CustomTransformInfo is org::allbinary::logic::visual::transform::info::TransformInfo does org::allbinary::logic::visual::transform::info::TransformInfoInterface {

    submethod TWEAK() { $jci_CustomTransformInfo or org::allbinary::logic::visual::transform::info::CustomTransformInfo.jclinit; }

    method jclinit() {
        return if $jci_CustomTransformInfo;
        $jci_CustomTransformInfo = True;
        org::allbinary::logic::visual::transform::info::TransformInfo.jclinit;
    }

    method initFields_CustomTransformInfo() {
        self;
    }
    method jinit_CustomTransformInfo_8($outputTypeName is copy, $inputOutputTypeName is copy, $inputOutputTypeFile is copy, $name is copy, $objectFileName is copy, $objectConfigFileName is copy, $templateFileName is copy, $dataFileName is copy) {
        self.jinit_TransformInfo_0();
        self.initFields_CustomTransformInfo();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::CustomTransformInfo', org::allbinary::logic::visual::transform::info::CustomTransformInfo);

