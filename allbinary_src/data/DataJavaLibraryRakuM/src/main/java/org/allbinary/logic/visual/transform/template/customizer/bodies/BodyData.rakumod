# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies
use v6.d;
need JR;
need java::lang::Object;
my $jci_BodyData;
my $jsf_BodyData__instance = Any;

class org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_VIEWNAMEKEY is rw = Any;
    has $.jf_MIN is rw = 0;

    submethod TWEAK() { $jci_BodyData or org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData.jclinit; }

    method jclinit() {
        return if $jci_BodyData;
        $jci_BodyData = True;
        $jsf_BodyData__instance = JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').new.jinit_BodyData_0();
    }
    method jsget_instance() is rw { $jci_BodyData or org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData.jclinit; $jsf_BodyData__instance }

    method initFields_BodyData() {
        $!jf_NAME = 'BODY_NAME';
        $!jf_VIEWNAMEKEY = 'Body';
        $!jf_MIN = 0;
        self;
    }
    method jinit_BodyData_0() {
        self.jinit_Object_0();
        self.initFields_BodyData();
        self;
    }
    method getInstance_0() {
        $jci_BodyData or org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData.jclinit;
        return $jsf_BodyData__instance;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData', org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData);

