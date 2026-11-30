# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::CostLayerInterfaceFactoryInterface;
my $jci_DemoLockedWithCostLayerInterfaceFactoryInterface;

role org::allbinary::game::layer::DemoLockedWithCostLayerInterfaceFactoryInterface does org::allbinary::game::layer::CostLayerInterfaceFactoryInterface {
}

class org::allbinary::game::layer::DemoLockedWithCostLayerInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DemoLockedWithCostLayerInterfaceFactoryInterface;
        $jci_DemoLockedWithCostLayerInterfaceFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::game::layer::DemoLockedWithCostLayerInterfaceFactoryInterface', org::allbinary::game::layer::DemoLockedWithCostLayerInterfaceFactoryInterface);
JR.register('org::allbinary::game::layer::DemoLockedWithCostLayerInterfaceFactoryInterface_jstatics', org::allbinary::game::layer::DemoLockedWithCostLayerInterfaceFactoryInterface_jstatics);
#jdeclare: isDemoLocked_0

