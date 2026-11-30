# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerInterfaceFactoryInterface;
my $jci_CostLayerInterfaceFactoryInterface;

role org::allbinary::game::layer::CostLayerInterfaceFactoryInterface does org::allbinary::layer::LayerInterfaceFactoryInterface {
}

class org::allbinary::game::layer::CostLayerInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CostLayerInterfaceFactoryInterface;
        $jci_CostLayerInterfaceFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::game::layer::CostLayerInterfaceFactoryInterface', org::allbinary::game::layer::CostLayerInterfaceFactoryInterface);
JR.register('org::allbinary::game::layer::CostLayerInterfaceFactoryInterface_jstatics', org::allbinary::game::layer::CostLayerInterfaceFactoryInterface_jstatics);
#jdeclare: getCost_0

