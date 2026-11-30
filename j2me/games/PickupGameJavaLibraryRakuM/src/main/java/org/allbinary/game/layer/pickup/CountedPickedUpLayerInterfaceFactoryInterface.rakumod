# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface;
need org::allbinary::layer::LayerInterfaceFactoryInterface;
my $jci_CountedPickedUpLayerInterfaceFactoryInterface;

role org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface does org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface does org::allbinary::layer::LayerInterfaceFactoryInterface {
}

class org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CountedPickedUpLayerInterfaceFactoryInterface;
        $jci_CountedPickedUpLayerInterfaceFactoryInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface', org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface);
JR.register('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface_jstatics', org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface_jstatics);
#jdeclare: getId_0 getTotal_0

