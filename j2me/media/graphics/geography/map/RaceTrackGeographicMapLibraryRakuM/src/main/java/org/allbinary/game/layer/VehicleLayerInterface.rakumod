# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerInterface;
need org::allbinary::game::layer::VehiclePropertiesCompositeInterface;
my $jci_VehicleLayerInterface;

role org::allbinary::game::layer::VehicleLayerInterface does org::allbinary::layer::LayerInterface does org::allbinary::game::layer::VehiclePropertiesCompositeInterface {
}

class org::allbinary::game::layer::VehicleLayerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_VehicleLayerInterface;
        $jci_VehicleLayerInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::game::layer::VehicleLayerInterface', org::allbinary::game::layer::VehicleLayerInterface);
JR.register('org::allbinary::game::layer::VehicleLayerInterface_jstatics', org::allbinary::game::layer::VehicleLayerInterface_jstatics);
#jdeclare: getGameKeyEventList_0 getSpeedBasicDecimal_0 isReadyForExplosion_0 getRotationAnimationInterface_0 setRotationAnimationInterface_1 isDestroyed_0 isFinish_0 getFinalPosition_0 handleFinish_0 getGeographicMapCellPositionTracking_0 getGeographicMapCellHistoryArray_0 setGeographicMapCellHistoryArray_1

