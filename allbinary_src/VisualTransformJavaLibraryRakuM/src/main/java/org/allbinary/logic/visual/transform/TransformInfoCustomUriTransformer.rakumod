# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::BasicTransformer;
my $jci_TransformInfoCustomUriTransformer;

class org::allbinary::logic::visual::transform::TransformInfoCustomUriTransformer is org::allbinary::logic::visual::transform::BasicTransformer {

    submethod TWEAK() { $jci_TransformInfoCustomUriTransformer or org::allbinary::logic::visual::transform::TransformInfoCustomUriTransformer.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoCustomUriTransformer;
        $jci_TransformInfoCustomUriTransformer = True;
        org::allbinary::logic::visual::transform::BasicTransformer.jclinit;
    }

    method initFields_TransformInfoCustomUriTransformer() {
        self;
    }
    method jinit_TransformInfoCustomUriTransformer_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        self.jinit_BasicTransformer_2($abeClientInformation, $transformInfoInterface);
        self.initFields_TransformInfoCustomUriTransformer();
        my $transformInfoObjectConfigInterface = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory').getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface);
        self.setURIResolver_1(JR.c('org::allbinary::data::tree::dom::CustomUriResolver').new.jinit_CustomUriResolver_2($transformInfoObjectConfigInterface.getImportUriPath_0(), self.getURIResolver_0()));
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::TransformInfoCustomUriTransformer', org::allbinary::logic::visual::transform::TransformInfoCustomUriTransformer);

