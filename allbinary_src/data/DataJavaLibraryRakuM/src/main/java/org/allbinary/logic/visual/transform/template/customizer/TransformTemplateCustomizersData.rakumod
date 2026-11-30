# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformTemplateCustomizersData;
my $jsf_TransformTemplateCustomizersData__NAME = 'TEMPLATE_CUSTOMIZERS_NAME';

class org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData is java::lang::Object {

    submethod TWEAK() { $jci_TransformTemplateCustomizersData or org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData.jclinit; }

    method jclinit() {
        return if $jci_TransformTemplateCustomizersData;
        $jci_TransformTemplateCustomizersData = True;
    }
    method jsget_NAME() is rw { $jci_TransformTemplateCustomizersData or org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData.jclinit; $jsf_TransformTemplateCustomizersData__NAME }

    method initFields_TransformTemplateCustomizersData() {
        self;
    }
    method jinit_TransformTemplateCustomizersData_0() {
        self.jinit_Object_0();
        self.initFields_TransformTemplateCustomizersData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData', org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData);

