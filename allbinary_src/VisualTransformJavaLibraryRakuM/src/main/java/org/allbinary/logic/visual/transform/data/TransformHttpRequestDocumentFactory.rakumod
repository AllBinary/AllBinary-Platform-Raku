# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformHttpRequestDocumentFactory;

class org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory is java::lang::Object {

    submethod TWEAK() { $jci_TransformHttpRequestDocumentFactory or org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformHttpRequestDocumentFactory;
        $jci_TransformHttpRequestDocumentFactory = True;
    }

    method initFields_TransformHttpRequestDocumentFactory() {
        self;
    }
    method jinit_TransformHttpRequestDocumentFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformHttpRequestDocumentFactory();
        self;
    }
    method getInstance_2($pageContext is copy, $weblisketSession is copy) {
        $jci_TransformHttpRequestDocumentFactory or org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory.jclinit;
        return JR.c('org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument').new.jinit_TransformHttpRequestDocument_2($pageContext, $weblisketSession);
    }
}


JR.register('org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory', org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory);

