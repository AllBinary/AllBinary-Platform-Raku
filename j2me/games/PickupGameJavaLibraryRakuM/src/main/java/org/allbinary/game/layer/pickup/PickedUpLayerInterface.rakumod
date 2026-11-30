# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerInterface;
my $jci_PickedUpLayerInterface;

role org::allbinary::game::layer::pickup::PickedUpLayerInterface does org::allbinary::layer::LayerInterface {
}

class org::allbinary::game::layer::pickup::PickedUpLayerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PickedUpLayerInterface;
        $jci_PickedUpLayerInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::layer::pickup::PickedUpLayerInterface', org::allbinary::game::layer::pickup::PickedUpLayerInterface);
JR.register('org::allbinary::game::layer::pickup::PickedUpLayerInterface_jstatics', org::allbinary::game::layer::pickup::PickedUpLayerInterface_jstatics);
#jdeclare: getPickedUpLayerInterfaceFactoryInterface_0 setPickedUp_0

