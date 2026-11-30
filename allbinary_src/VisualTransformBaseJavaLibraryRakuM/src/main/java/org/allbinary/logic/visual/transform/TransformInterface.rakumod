# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface;
need org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface;
my $jci_TransformInterface;

role org::allbinary::logic::visual::transform::TransformInterface does org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface does org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface {
}

class org::allbinary::logic::visual::transform::TransformInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TransformInterface;
        $jci_TransformInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::logic::visual::transform::TransformInterface', org::allbinary::logic::visual::transform::TransformInterface);
JR.register('org::allbinary::logic::visual::transform::TransformInterface_jstatics', org::allbinary::logic::visual::transform::TransformInterface_jstatics);
#jdeclare: getTypeId_0 setTransformDocumentInterface_1 getTransformDocumentInterface_0 view_0

