# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoDomNode;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_TransformInfoDomNodeView;

class org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView is org::allbinary::logic::visual::transform::info::TransformInfoDomNode does org::allbinary::data::tree::dom::DomNodeInterface {

    submethod TWEAK() { $jci_TransformInfoDomNodeView or org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoDomNodeView;
        $jci_TransformInfoDomNodeView = True;
        org::allbinary::logic::visual::transform::info::TransformInfoDomNode.jclinit;
    }

    method initFields_TransformInfoDomNodeView() {
        self;
    }
    multi method jinit_TransformInfoDomNodeView_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $mapping is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_TransformInfoDomNode_2($transformInfoInterface, $mapping);
        self.initFields_TransformInfoDomNodeView();
        self;
    }
    multi method jinit_TransformInfoDomNodeView_1($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }) {
        self.jinit_TransformInfoDomNode_1($transformInfoInterface);
        self.initFields_TransformInfoDomNodeView();
        self;
    }
    multi method jinit_TransformInfoDomNodeView_2($name is copy where { !.defined || $_ ~~ Str }, $mappedName is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_TransformInfoDomNode_2($name, $mappedName);
        self.initFields_TransformInfoDomNodeView();
        self;
    }
    multi method jinit_TransformInfoDomNodeView_1($name is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_TransformInfoDomNode_2($name, Any);
        self.initFields_TransformInfoDomNodeView();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
        my $subViewNode = $document.createElement_1($transformInfoData.jf_NAME);
        my $viewNameAttr = $document.createAttribute_1($transformInfoData.jf_NAME);
        $viewNameAttr.setValue_1(self.getTransformInfoInterface_0().getName_0());
        my $componentNodeAttributes = $subViewNode.getAttributes_0();
        $componentNodeAttributes.setNamedItem_1($viewNameAttr);
        if (((self.getMappedName_0()).defined)) {
            my $mappedNameAttr = $document.createAttribute_1($transformInfoData.jf_MAPPED);
            $mappedNameAttr.setValue_1(self.getMappedName_0());
            $componentNodeAttributes.setNamedItem_1($mappedNameAttr);
        }
        return $subViewNode;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView', org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView);

