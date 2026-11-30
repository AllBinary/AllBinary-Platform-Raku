# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface;
my $jci_TransformInfoHttpStoreInterface;

role org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface does org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface {
}

class org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TransformInfoHttpStoreInterface;
        $jci_TransformInfoHttpStoreInterface = True;
    }
    
    
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface', org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface);
JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface_jstatics', org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface_jstatics);
#jdeclare: setStoreName_1 getStoreName_0

