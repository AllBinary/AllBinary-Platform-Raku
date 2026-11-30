# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::BasicTransformer;
my $jci_StoreTransformer;

class org::allbinary::logic::visual::transform::StoreTransformer is org::allbinary::logic::visual::transform::BasicTransformer {

    submethod TWEAK() { $jci_StoreTransformer or org::allbinary::logic::visual::transform::StoreTransformer.jclinit; }

    method jclinit() {
        return if $jci_StoreTransformer;
        $jci_StoreTransformer = True;
        org::allbinary::logic::visual::transform::BasicTransformer.jclinit;
    }

    method initFields_StoreTransformer() {
        self;
    }
    method jinit_StoreTransformer_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        self.jinit_BasicTransformer_2($abeClientInformation, $transformInfoInterface);
        self.initFields_StoreTransformer();
        self.setURIResolver_1(JR.c('org::allbinary::data::tree::dom::StoreUriResolver').new.jinit_StoreUriResolver_2(self.getTransformInfoInterface_0(), self.getURIResolver_0()));
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::StoreTransformer', org::allbinary::logic::visual::transform::StoreTransformer);

