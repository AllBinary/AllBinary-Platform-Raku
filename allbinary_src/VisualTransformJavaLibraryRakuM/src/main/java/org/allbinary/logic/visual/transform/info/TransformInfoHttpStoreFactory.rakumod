# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoFactoryInterface;
my $jci_TransformInfoHttpStoreFactory;
my $jsf_TransformInfoHttpStoreFactory__instance = Any;

class org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory is java::lang::Object does org::allbinary::logic::visual::transform::info::TransformInfoFactoryInterface {

    submethod TWEAK() { $jci_TransformInfoHttpStoreFactory or org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHttpStoreFactory;
        $jci_TransformInfoHttpStoreFactory = True;
        $jsf_TransformInfoHttpStoreFactory__instance = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory').new.jinit_TransformInfoHttpStoreFactory_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoHttpStoreFactory or org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory.jclinit; $jsf_TransformInfoHttpStoreFactory__instance }

    method initFields_TransformInfoHttpStoreFactory() {
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoHttpStoreFactory or org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory.jclinit;
        return $jsf_TransformInfoHttpStoreFactory__instance;
    }
    method jinit_TransformInfoHttpStoreFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoHttpStoreFactory();
        self;
    }
    method getInstance_3($databaseHashMap is copy, $propertiesHashMap is copy, $pageContext is copy) {
        return JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpStore').new.jinit_TransformInfoHttpStore_3($databaseHashMap, $propertiesHashMap, $pageContext);
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory', org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory);

