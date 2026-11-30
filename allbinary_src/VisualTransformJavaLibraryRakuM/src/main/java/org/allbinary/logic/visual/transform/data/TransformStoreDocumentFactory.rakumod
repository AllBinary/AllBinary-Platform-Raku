# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformStoreDocumentFactory;

class org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory is java::lang::Object {

    submethod TWEAK() { $jci_TransformStoreDocumentFactory or org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformStoreDocumentFactory;
        $jci_TransformStoreDocumentFactory = True;
    }

    method initFields_TransformStoreDocumentFactory() {
        self;
    }
    method jinit_TransformStoreDocumentFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformStoreDocumentFactory();
        self;
    }
    method getInstance_2($pageContext is copy, $weblisketSession is copy) {
        $jci_TransformStoreDocumentFactory or org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory.jclinit;
        return JR.c('org::allbinary::logic::visual::transform::data::TransformStoreDocument').new.jinit_TransformStoreDocument_2($pageContext, $weblisketSession);
    }
    method getInstance_1($searchRequest is copy) {
        $jci_TransformStoreDocumentFactory or org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory.jclinit;
        return JR.c('org::allbinary::logic::visual::transform::data::TransformStoreDocument').new.jinit_TransformStoreDocument_1($searchRequest);
    }
}


JR.register('org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory', org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory);

