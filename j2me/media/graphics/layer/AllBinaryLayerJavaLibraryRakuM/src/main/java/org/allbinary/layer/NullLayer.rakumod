# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::Layer;
my $jci_NullLayer;
my $jsf_NullLayer__instance = Any;

class org::allbinary::layer::NullLayer is org::allbinary::layer::Layer {

    submethod TWEAK() { $jci_NullLayer or org::allbinary::layer::NullLayer.jclinit; }

    method jclinit() {
        return if $jci_NullLayer;
        $jci_NullLayer = True;
        org::allbinary::layer::Layer.jclinit;
        $jsf_NullLayer__instance = JR.c('org::allbinary::layer::NullLayer').new.jinit_NullLayer_0();
    }
    method jsget_instance() is rw { $jci_NullLayer or org::allbinary::layer::NullLayer.jclinit; $jsf_NullLayer__instance }

    method initFields_NullLayer() {
        self;
    }
    method getInstance_0() {
        $jci_NullLayer or org::allbinary::layer::NullLayer.jclinit;
        return $jsf_NullLayer__instance;
    }
    method jinit_NullLayer_0() {
        self.jinit_Layer_2(0, 0);
        self.initFields_NullLayer();
        self;
    }
    method paint_1($graphics is copy) {
    }
}


JR.register('org::allbinary::layer::NullLayer', org::allbinary::layer::NullLayer);

