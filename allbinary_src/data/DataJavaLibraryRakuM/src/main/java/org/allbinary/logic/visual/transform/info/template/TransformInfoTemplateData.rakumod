# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.template
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoTemplateData;
my $jsf_TransformInfoTemplateData__instance = Any;

class org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData is java::lang::Object {
    has $.jf_UNCRYPTED_EXTENSION is rw = Any;
    has $.jf_ENCRYPTED_EXTENSION is rw = Any;

    submethod TWEAK() { $jci_TransformInfoTemplateData or org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoTemplateData;
        $jci_TransformInfoTemplateData = True;
        $jsf_TransformInfoTemplateData__instance = JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').new.jinit_TransformInfoTemplateData_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoTemplateData or org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData.jclinit; $jsf_TransformInfoTemplateData__instance }

    method initFields_TransformInfoTemplateData() {
        $!jf_UNCRYPTED_EXTENSION = 'xsl';
        $!jf_ENCRYPTED_EXTENSION = 'abv';
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoTemplateData or org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData.jclinit;
        return $jsf_TransformInfoTemplateData__instance;
    }
    method jinit_TransformInfoTemplateData_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoTemplateData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData', org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData);

