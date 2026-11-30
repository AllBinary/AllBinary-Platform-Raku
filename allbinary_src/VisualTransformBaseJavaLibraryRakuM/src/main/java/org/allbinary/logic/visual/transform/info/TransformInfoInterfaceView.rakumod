# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_TransformInfoInterfaceView;

class org::allbinary::logic::visual::transform::info::TransformInfoInterfaceView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_transformInfoInterface is rw = Any;

    submethod TWEAK() { $jci_TransformInfoInterfaceView or org::allbinary::logic::visual::transform::info::TransformInfoInterfaceView.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoInterfaceView;
        $jci_TransformInfoInterfaceView = True;
    }

    method initFields_TransformInfoInterfaceView() {
        self;
    }
    method jinit_TransformInfoInterfaceView_1($transformInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfoInterfaceView();
        $!jf_transformInfoInterface = $transformInfoInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, $!jf_transformInfoInterface.toHashMap_0());
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoInterfaceView', org::allbinary::logic::visual::transform::info::TransformInfoInterfaceView);

