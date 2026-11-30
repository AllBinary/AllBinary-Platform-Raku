# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoFactory;

class org::allbinary::logic::visual::transform::info::TransformInfoFactory is java::lang::Object {

    submethod TWEAK() { $jci_TransformInfoFactory or org::allbinary::logic::visual::transform::info::TransformInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoFactory;
        $jci_TransformInfoFactory = True;
    }

    method initFields_TransformInfoFactory() {
        self;
    }
    method jinit_TransformInfoFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoFactory();
        self;
    }
    method getInstance_0() {
        return Any;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoFactory', org::allbinary::logic::visual::transform::info::TransformInfoFactory);

