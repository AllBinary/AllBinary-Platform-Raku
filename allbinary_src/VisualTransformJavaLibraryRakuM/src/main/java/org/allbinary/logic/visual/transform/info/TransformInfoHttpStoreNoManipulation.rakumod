# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoHttpStore;
my $jci_TransformInfoHttpStoreNoManipulation;

class org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreNoManipulation is org::allbinary::logic::visual::transform::info::TransformInfoHttpStore {

    submethod TWEAK() { $jci_TransformInfoHttpStoreNoManipulation or org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreNoManipulation.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHttpStoreNoManipulation;
        $jci_TransformInfoHttpStoreNoManipulation = True;
        org::allbinary::logic::visual::transform::info::TransformInfoHttpStore.jclinit;
    }

    method initFields_TransformInfoHttpStoreNoManipulation() {
        self;
    }
    method jinit_TransformInfoHttpStoreNoManipulation_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TransformInfoHttpStore_2($propertiesHashMap, $pageContext);
        self.initFields_TransformInfoHttpStoreNoManipulation();
        self;
    }
    method setObjectConfigFile_1($value is copy) {
        self.setObjectConfigFileName_1($value);
        self.setObjectConfigInterface_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigNoManipulationFactory').getInstance_0().getInstance_2(self, self.getObjectConfigFilePath_0()));
    }
    method setObjectConfig_1($value is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Should not set from config'));
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreNoManipulation', org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreNoManipulation);

