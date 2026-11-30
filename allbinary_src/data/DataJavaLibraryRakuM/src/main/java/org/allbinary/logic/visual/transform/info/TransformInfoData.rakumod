# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoData;
my $jsf_TransformInfoData__instance = Any;

class org::allbinary::logic::visual::transform::info::TransformInfoData is java::lang::Object {
    has $.jf_PARENT is rw = Any;
    has $.jf_MAPPED is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;
    has $.jf_CATEGORY is rw = Any;
    has $.jf_OBJECTFILENAME is rw = Any;
    has $.jf_OBJECT is rw = Any;
    has $.jf_OBJECTCONFIGFILENAME is rw = Any;
    has $.jf_OBJECTCONFIG is rw = Any;
    has $.jf_TEMPLATEFILENAME is rw = Any;
    has $.jf_TEMPLATE is rw = Any;
    has $.jf_DATAFILENAME is rw = Any;
    has $.jf_DATA is rw = Any;
    has $.jf_LABEL is rw = Any;
    has $.jf_OWNER is rw = Any;
    has $.jf_PARTIAL is rw = Any;

    submethod TWEAK() { $jci_TransformInfoData or org::allbinary::logic::visual::transform::info::TransformInfoData.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoData;
        $jci_TransformInfoData = True;
        $jsf_TransformInfoData__instance = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').new.jinit_TransformInfoData_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoData or org::allbinary::logic::visual::transform::info::TransformInfoData.jclinit; $jsf_TransformInfoData__instance }

    method initFields_TransformInfoData() {
        $!jf_PARENT = 'TRANSFORM_INFO_PARENT';
        $!jf_MAPPED = 'TRANSFORM_INFO_MAPPED';
        $!jf_NAME = 'TRANSFORM_INFO_NAME';
        $!jf_DESCRIPTION = 'TRANSFORM_INFO_DESCRIPTION';
        $!jf_CATEGORY = 'TRANSFORM_INFO_CATEGORY';
        $!jf_OBJECTFILENAME = 'TRANSFORM_INFO_OBJECTFILENAME';
        $!jf_OBJECT = 'TRANSFORM_INFO_OBJECT';
        $!jf_OBJECTCONFIGFILENAME = 'TRANSFORM_INFO_OBJECTCONFIGFILENAME';
        $!jf_OBJECTCONFIG = 'TRANSFORM_INFO_OBJECTCONFIG';
        $!jf_TEMPLATEFILENAME = 'TRANSFORM_INFO_TEMPLATEFILENAME';
        $!jf_TEMPLATE = 'TRANSFORM_INFO_TEMPLATE';
        $!jf_DATAFILENAME = 'TRANSFORM_INFO_DATAFILENAME';
        $!jf_DATA = 'TRANSFORM_INFO_DATA';
        $!jf_LABEL = 'TRANSFORM_INFO_LABEL';
        $!jf_OWNER = (JR.s('OWNER_') ~ JR.s($!jf_NAME));
        $!jf_PARTIAL = (JR.s('PARTIAL_') ~ JR.s($!jf_NAME));
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoData or org::allbinary::logic::visual::transform::info::TransformInfoData.jclinit;
        return $jsf_TransformInfoData__instance;
    }
    method jinit_TransformInfoData_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoData', org::allbinary::logic::visual::transform::info::TransformInfoData);

