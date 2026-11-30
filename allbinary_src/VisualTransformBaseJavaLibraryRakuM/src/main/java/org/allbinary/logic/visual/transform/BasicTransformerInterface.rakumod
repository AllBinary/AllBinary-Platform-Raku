# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface;
my $jci_BasicTransformerInterface;

role org::allbinary::logic::visual::transform::BasicTransformerInterface does org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface {
}

class org::allbinary::logic::visual::transform::BasicTransformerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BasicTransformerInterface;
        $jci_BasicTransformerInterface = True;
    }
    
    
    
    
    
    
}


JR.register('org::allbinary::logic::visual::transform::BasicTransformerInterface', org::allbinary::logic::visual::transform::BasicTransformerInterface);
JR.register('org::allbinary::logic::visual::transform::BasicTransformerInterface_jstatics', org::allbinary::logic::visual::transform::BasicTransformerInterface_jstatics);
#jdeclare: setInputStream_1 setURIResolver_1 getStreamSource_0 getInputStream_0 getURIResolver_0 translate_1

