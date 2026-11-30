# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerFactoryInterface;
my $jci_AllBinaryLayerFactory;

class org::allbinary::layer::AllBinaryLayerFactory is java::lang::Object does org::allbinary::layer::AllBinaryLayerFactoryInterface {
    has $.jf_rectangle is rw = Any;

    submethod TWEAK() { $jci_AllBinaryLayerFactory or org::allbinary::layer::AllBinaryLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryLayerFactory;
        $jci_AllBinaryLayerFactory = True;
    }

    method initFields_AllBinaryLayerFactory() {
        self;
    }
    method jinit_AllBinaryLayerFactory_1($rectangle is copy) {
        self.jinit_Object_0();
        self.initFields_AllBinaryLayerFactory();
        $!jf_rectangle = $rectangle;
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::layer::AllBinaryLayer').new.jinit_AllBinaryLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_rectangle, JR.c('org::allbinary::view::ViewPosition').getInstanceD_0());
    }
}


JR.register('org::allbinary::layer::AllBinaryLayerFactory', org::allbinary::layer::AllBinaryLayerFactory);

