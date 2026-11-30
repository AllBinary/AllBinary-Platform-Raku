# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicLayerPlacement;

class org::allbinary::game::layer::BasicLayerPlacement is java::lang::Object {
    has $.jf_layerType is rw = Any;
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_BasicLayerPlacement or org::allbinary::game::layer::BasicLayerPlacement.jclinit; }

    method jclinit() {
        return if $jci_BasicLayerPlacement;
        $jci_BasicLayerPlacement = True;
    }

    method initFields_BasicLayerPlacement() {
        self;
    }
    method jinit_BasicLayerPlacement_3($layerType is copy, $width is copy, $height is copy) {
        self.jinit_Object_0();
        self.initFields_BasicLayerPlacement();
        $!jf_layerType = $layerType;
        $!jf_width = $width;
        $!jf_height = $height;
        self;
    }
    method getWidth_0() {
        return $!jf_width;
    }
    method getHeight_0() {
        return $!jf_height;
    }
    method getLayerType_0() {
        return $!jf_layerType;
    }
    method setLayerType_1($layerType is copy) {
        $!jf_layerType = $layerType;
    }
}


JR.register('org::allbinary::game::layer::BasicLayerPlacement', org::allbinary::game::layer::BasicLayerPlacement);

