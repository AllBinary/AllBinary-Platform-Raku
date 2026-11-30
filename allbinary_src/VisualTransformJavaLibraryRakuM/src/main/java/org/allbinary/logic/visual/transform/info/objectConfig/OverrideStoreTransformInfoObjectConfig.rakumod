# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig;
my $jci_OverrideStoreTransformInfoObjectConfig;

class org::allbinary::logic::visual::transform::info::objectConfig::OverrideStoreTransformInfoObjectConfig is org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig {

    submethod TWEAK() { $jci_OverrideStoreTransformInfoObjectConfig or org::allbinary::logic::visual::transform::info::objectConfig::OverrideStoreTransformInfoObjectConfig.jclinit; }

    method jclinit() {
        return if $jci_OverrideStoreTransformInfoObjectConfig;
        $jci_OverrideStoreTransformInfoObjectConfig = True;
        org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig.jclinit;
    }

    method initFields_OverrideStoreTransformInfoObjectConfig() {
        self;
    }
    method jinit_OverrideStoreTransformInfoObjectConfig_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        self.jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation, $transformInfoInterface);
        self.initFields_OverrideStoreTransformInfoObjectConfig();
        self;
    }
    method jinit_OverrideStoreTransformInfoObjectConfig_3($abeClientInformation is copy, $transformInfoInterface is copy, $document is copy) {
        self.jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation, $transformInfoInterface, $document);
        self.initFields_OverrideStoreTransformInfoObjectConfig();
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method jinit_OverrideStoreTransformInfoObjectConfig_4($abeClientInformation is copy, $transformInfoInterface is copy, $name is copy, $type is copy) {
        self.jinit_GenericStoreTransformInfoObjectConfig_4($abeClientInformation, $transformInfoInterface, $name, $type);
        self.initFields_OverrideStoreTransformInfoObjectConfig();
        self.setDocument_1(self.generate_1(self.toXmlDoc_0()));
        self;
    }
    method generate_1($objectConfigDocument is copy) {
        my $newObjectConfigDocument = self.org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig::generate_1($objectConfigDocument);
        return $newObjectConfigDocument;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::OverrideStoreTransformInfoObjectConfig', org::allbinary::logic::visual::transform::info::objectConfig::OverrideStoreTransformInfoObjectConfig);

