# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformDocumentFactory;

class org::allbinary::logic::visual::transform::data::TransformDocumentFactory is java::lang::Object {

    submethod TWEAK() { $jci_TransformDocumentFactory or org::allbinary::logic::visual::transform::data::TransformDocumentFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformDocumentFactory;
        $jci_TransformDocumentFactory = True;
    }

    method initFields_TransformDocumentFactory() {
        self;
    }
    method jinit_TransformDocumentFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformDocumentFactory();
        self;
    }
    method getInstance_0() {
        $jci_TransformDocumentFactory or org::allbinary::logic::visual::transform::data::TransformDocumentFactory.jclinit;
        return JR.c('org::allbinary::logic::visual::transform::data::TransformDocument').new.jinit_TransformDocument_0();
    }
}


JR.register('org::allbinary::logic::visual::transform::data::TransformDocumentFactory', org::allbinary::logic::visual::transform::data::TransformDocumentFactory);

