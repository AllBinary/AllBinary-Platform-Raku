# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::NamedInterface;
need org::allbinary::graphics::paint::PaintableInterface;
need org::allbinary::game::identification::GroupInterfaceCompositeInterface;
need org::allbinary::layer::PositionInterface;
my $jci_LayerInterface;

role org::allbinary::layer::LayerInterface does org::allbinary::layer::NamedInterface does org::allbinary::graphics::paint::PaintableInterface does org::allbinary::game::identification::GroupInterfaceCompositeInterface does org::allbinary::layer::PositionInterface {
}

class org::allbinary::layer::LayerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LayerInterface;
        $jci_LayerInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::layer::LayerInterface', org::allbinary::layer::LayerInterface);
JR.register('org::allbinary::layer::LayerInterface_jstatics', org::allbinary::layer::LayerInterface_jstatics);
#jdeclare: getHeight_0 getWidth_0 getHalfHeight_0 getHalfWidth_0 getXP_0 getYP_0 getZP_0 getX2_0 getY2_0 getZ2_0 isVisible_0 moveDXYZ_3 setVisible_1 implmentsTickableInterface_0 implmentsCollidableInterface_0 implmentsGameInputInterface_0 implmentsArtificialIntelligenceCompositeInterface_0 getType_0

