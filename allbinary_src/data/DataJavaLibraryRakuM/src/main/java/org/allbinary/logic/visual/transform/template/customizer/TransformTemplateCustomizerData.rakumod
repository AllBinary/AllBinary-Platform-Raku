# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformTemplateCustomizerData;
my $jsf_TransformTemplateCustomizerData__NAME = 'TEMPLATE_CUSTOMIZER_NAME';

class org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData is java::lang::Object {

    submethod TWEAK() { $jci_TransformTemplateCustomizerData or org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData.jclinit; }

    method jclinit() {
        return if $jci_TransformTemplateCustomizerData;
        $jci_TransformTemplateCustomizerData = True;
    }
    method jsget_NAME() is rw { $jci_TransformTemplateCustomizerData or org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData.jclinit; $jsf_TransformTemplateCustomizerData__NAME }

    method initFields_TransformTemplateCustomizerData() {
        self;
    }
    method jinit_TransformTemplateCustomizerData_0() {
        self.jinit_Object_0();
        self.initFields_TransformTemplateCustomizerData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData', org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData);

