# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerInterface;
my $jci_DropLayerInterface;

role org::allbinary::game::layer::drop::DropLayerInterface does org::allbinary::layer::LayerInterface {
}

class org::allbinary::game::layer::drop::DropLayerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DropLayerInterface;
        $jci_DropLayerInterface = True;
    }
    
}


JR.register('org::allbinary::game::layer::drop::DropLayerInterface', org::allbinary::game::layer::drop::DropLayerInterface);
JR.register('org::allbinary::game::layer::drop::DropLayerInterface_jstatics', org::allbinary::game::layer::drop::DropLayerInterface_jstatics);
#jdeclare: getDroppedLayer_0

