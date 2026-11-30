# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.data
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoDataData;
my $jsf_TransformInfoDataData__instance = Any;

class org::allbinary::logic::visual::transform::info::data::TransformInfoDataData is java::lang::Object {
    has $.jf_UNCRYPTED_EXTENSION is rw = Any;
    has $.jf_ENCRYPTED_EXTENSION is rw = Any;

    submethod TWEAK() { $jci_TransformInfoDataData or org::allbinary::logic::visual::transform::info::data::TransformInfoDataData.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoDataData;
        $jci_TransformInfoDataData = True;
        $jsf_TransformInfoDataData__instance = JR.c('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData').new.jinit_TransformInfoDataData_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoDataData or org::allbinary::logic::visual::transform::info::data::TransformInfoDataData.jclinit; $jsf_TransformInfoDataData__instance }

    method initFields_TransformInfoDataData() {
        $!jf_UNCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_UNCRYPTED_EXTENSION;
        $!jf_ENCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_ENCRYPTED_EXTENSION;
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoDataData or org::allbinary::logic::visual::transform::info::data::TransformInfoDataData.jclinit;
        return $jsf_TransformInfoDataData__instance;
    }
    method jinit_TransformInfoDataData_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoDataData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData', org::allbinary::logic::visual::transform::info::data::TransformInfoDataData);

