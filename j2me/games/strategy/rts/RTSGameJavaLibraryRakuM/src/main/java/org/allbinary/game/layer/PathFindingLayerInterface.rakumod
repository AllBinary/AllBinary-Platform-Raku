# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::WaypointLayerInterface;
need org::allbinary::game::input::GameKeyEventSourceInterface;
need org::allbinary::game::identification::GroupInterfaceCompositeInterface;
need org::allbinary::game::combat::destroy::DestroyableInterface;
my $jci_PathFindingLayerInterface;

role org::allbinary::game::layer::PathFindingLayerInterface does org::allbinary::game::layer::waypoint::WaypointLayerInterface does org::allbinary::game::input::GameKeyEventSourceInterface does org::allbinary::game::identification::GroupInterfaceCompositeInterface does org::allbinary::game::combat::destroy::DestroyableInterface {
}

class org::allbinary::game::layer::PathFindingLayerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PathFindingLayerInterface;
        $jci_PathFindingLayerInterface = True;
    }
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::game::layer::PathFindingLayerInterface', org::allbinary::game::layer::PathFindingLayerInterface);
JR.register('org::allbinary::game::layer::PathFindingLayerInterface_jstatics', org::allbinary::game::layer::PathFindingLayerInterface_jstatics);
#jdeclare: getEndGeographicMapCellPositionList_0 shouldHandleStartSameAsEnd_0 getGeographicMapCellPositionArea_0 getHudPaintable_0 handleCost_1 getParentLayer_0 getRTSLayer2LogHelper_0 setTarget_1

