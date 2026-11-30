# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
my $jci_PickedUpLayerType;

class org::allbinary::game::layer::pickup::PickedUpLayerType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_PickedUpLayerType or org::allbinary::game::layer::pickup::PickedUpLayerType.jclinit; }

    method jclinit() {
        return if $jci_PickedUpLayerType;
        $jci_PickedUpLayerType = True;
    }

    method initFields_PickedUpLayerType() {
        self;
    }
    method jinit_PickedUpLayerType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_PickedUpLayerType();
        $!jf_name = $name;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::layer::pickup::PickedUpLayerType', org::allbinary::game::layer::pickup::PickedUpLayerType);

