# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoObjectConfigData;
my $jsf_TransformInfoObjectConfigData__instance = Any;

class org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_VARKEY is rw = Any;
    has $.jf_UNCRYPTED_EXTENSION is rw = Any;
    has $.jf_ENCRYPTED_EXTENSION is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectConfigData or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectConfigData;
        $jci_TransformInfoObjectConfigData = True;
        $jsf_TransformInfoObjectConfigData__instance = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').new.jinit_TransformInfoObjectConfigData_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoObjectConfigData or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData.jclinit; $jsf_TransformInfoObjectConfigData__instance }

    method initFields_TransformInfoObjectConfigData() {
        $!jf_NAME = 'OBJECTCONFIG_NAME';
        $!jf_VARKEY = '$';
        $!jf_UNCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_UNCRYPTED_EXTENSION;
        $!jf_ENCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_ENCRYPTED_EXTENSION;
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoObjectConfigData or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData.jclinit;
        return $jsf_TransformInfoObjectConfigData__instance;
    }
    method jinit_TransformInfoObjectConfigData_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectConfigData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData', org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData);

