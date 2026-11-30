# Generated Code Do Not Modify
# package org.allbinary.business.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::CategoryView;
need org::allbinary::logic::visual::transform::TransformInterface;
my $jci_CategoryComponent;

class org::allbinary::business::category::CategoryComponent is org::allbinary::business::category::CategoryView does org::allbinary::logic::visual::transform::TransformInterface {
    has $.jf_NO_TYPE is rw = 0;

    submethod TWEAK() { $jci_CategoryComponent or org::allbinary::business::category::CategoryComponent.jclinit; }

    method jclinit() {
        return if $jci_CategoryComponent;
        $jci_CategoryComponent = True;
        org::allbinary::business::category::CategoryView.jclinit;
    }

    method initFields_CategoryComponent() {
        $!jf_NO_TYPE = 0;
        self;
    }
    method jinit_CategoryComponent_1($categoryInterface is copy) {
        self.jinit_CategoryView_1($categoryInterface);
        self.initFields_CategoryComponent();
        self;
    }
    method getTypeId_0() {
        return $!jf_NO_TYPE;
    }
    method getTransformDocumentInterface_0() {
        return Any;
    }
    method getTransformInfoInterface_0() {
        return Any;
    }
    method setTransformDocumentInterface_1($viewDocumentInterface is copy) {
    }
    method toXmlDoc_0() {
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        $document.appendChild_1(JR.c('org::allbinary::business::category::CategoryView').new.jinit_CategoryView_1(self.getCategoryInterface_0()).toXmlNode_1($document));
        return $document;
    }
    method view_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::category::CategoryComponent', org::allbinary::business::category::CategoryComponent);

