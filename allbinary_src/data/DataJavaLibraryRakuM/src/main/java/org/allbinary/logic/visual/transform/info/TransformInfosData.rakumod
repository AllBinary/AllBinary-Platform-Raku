# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfosData;
my $jsf_TransformInfosData__instance = Any;

class org::allbinary::logic::visual::transform::info::TransformInfosData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_GROUP is rw = Any;
    has $.jf_ALL is rw = Any;
    has $.jf_PREVIEW is rw = Any;
    has $.jf_SMALL_PREVIEW is rw = Any;

    submethod TWEAK() { $jci_TransformInfosData or org::allbinary::logic::visual::transform::info::TransformInfosData.jclinit; }

    method jclinit() {
        return if $jci_TransformInfosData;
        $jci_TransformInfosData = True;
        $jsf_TransformInfosData__instance = JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').new.jinit_TransformInfosData_0();
    }
    method jsget_instance() is rw { $jci_TransformInfosData or org::allbinary::logic::visual::transform::info::TransformInfosData.jclinit; $jsf_TransformInfosData__instance }

    method initFields_TransformInfosData() {
        $!jf_NAME = 'TRANSFORM_INFOS_NAME';
        $!jf_GROUP = 'TRANSFORM_INFOS_GROUP';
        $!jf_ALL = 'TRANSFORM_INFOS_ALL';
        $!jf_PREVIEW = 'TRANSFORM_INFOS_PREVIEW';
        $!jf_SMALL_PREVIEW = 'TRANSFORM_INFOS_SMALL_PREVIEW';
        self;
    }
    method jinit_TransformInfosData_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfosData();
        self;
    }
    method getInstance_0() {
        $jci_TransformInfosData or org::allbinary::logic::visual::transform::info::TransformInfosData.jclinit;
        return $jsf_TransformInfosData__instance;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfosData', org::allbinary::logic::visual::transform::info::TransformInfosData);

