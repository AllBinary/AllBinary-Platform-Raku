# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerPlacementType;

class org::allbinary::game::layer::LayerPlacementType is java::lang::Object {
    has $.jf_type is rw = 0;

    submethod TWEAK() { $jci_LayerPlacementType or org::allbinary::game::layer::LayerPlacementType.jclinit; }

    method jclinit() {
        return if $jci_LayerPlacementType;
        $jci_LayerPlacementType = True;
    }

    method initFields_LayerPlacementType() {
        self;
    }
    method jinit_LayerPlacementType_1($type is copy) {
        self.jinit_Object_0();
        self.initFields_LayerPlacementType();
        $!jf_type = $type;
        self;
    }
    method getType_0() {
        return $!jf_type;
    }
    method setType_1($type is copy) {
        $!jf_type = $type;
    }
}


JR.register('org::allbinary::game::layer::LayerPlacementType', org::allbinary::game::layer::LayerPlacementType);

