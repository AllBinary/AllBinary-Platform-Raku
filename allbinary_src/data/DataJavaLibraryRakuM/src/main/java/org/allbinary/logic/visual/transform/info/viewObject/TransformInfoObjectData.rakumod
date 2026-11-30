# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.viewObject
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoObjectData;
my $jsf_TransformInfoObjectData__instance = Any;

class org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData is java::lang::Object {
    has $.jf_UNCRYPTED_EXTENSION is rw = Any;
    has $.jf_ENCRYPTED_EXTENSION is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectData or org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectData;
        $jci_TransformInfoObjectData = True;
        $jsf_TransformInfoObjectData__instance = JR.c('org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData').new.jinit_TransformInfoObjectData_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoObjectData or org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData.jclinit; $jsf_TransformInfoObjectData__instance }

    method initFields_TransformInfoObjectData() {
        $!jf_UNCRYPTED_EXTENSION = 'class';
        $!jf_ENCRYPTED_EXTENSION = 'abw';
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoObjectData or org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData.jclinit;
        return $jsf_TransformInfoObjectData__instance;
    }
    method jinit_TransformInfoObjectData_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData', org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData);

