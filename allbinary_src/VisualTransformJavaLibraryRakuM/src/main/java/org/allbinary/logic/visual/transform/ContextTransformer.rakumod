# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::BasicTransformer;
my $jci_ContextTransformer;

class org::allbinary::logic::visual::transform::ContextTransformer is org::allbinary::logic::visual::transform::BasicTransformer {

    submethod TWEAK() { $jci_ContextTransformer or org::allbinary::logic::visual::transform::ContextTransformer.jclinit; }

    method jclinit() {
        return if $jci_ContextTransformer;
        $jci_ContextTransformer = True;
        org::allbinary::logic::visual::transform::BasicTransformer.jclinit;
    }

    method initFields_ContextTransformer() {
        self;
    }
    method jinit_ContextTransformer_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        self.jinit_BasicTransformer_2($abeClientInformation, $transformInfoInterface);
        self.initFields_ContextTransformer();
        self.setURIResolver_1(JR.c('org::allbinary::data::tree::dom::ContextUriResolver').new.jinit_ContextUriResolver_1(self.getURIResolver_0()));
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::ContextTransformer', org::allbinary::logic::visual::transform::ContextTransformer);

