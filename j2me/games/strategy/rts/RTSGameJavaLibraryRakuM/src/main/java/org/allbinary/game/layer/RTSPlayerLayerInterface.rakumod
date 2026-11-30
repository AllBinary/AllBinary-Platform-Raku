# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHudCompositeInterface;
need org::allbinary::game::input::BuildMenuCompositeInterface;
need org::allbinary::game::input::PlayerGameInputCompositeInterface;
need org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface;
need org::allbinary::game::tick::TickableInterface;
need org::allbinary::game::layer::PathFindingLayerInterface;
my $jci_RTSPlayerLayerInterface;

role org::allbinary::game::layer::RTSPlayerLayerInterface does org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHudCompositeInterface does org::allbinary::game::input::BuildMenuCompositeInterface does org::allbinary::game::input::PlayerGameInputCompositeInterface does org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface does org::allbinary::game::tick::TickableInterface does org::allbinary::game::layer::PathFindingLayerInterface {
}

class org::allbinary::game::layer::RTSPlayerLayerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_RTSPlayerLayerInterface;
        $jci_RTSPlayerLayerInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::game::layer::RTSPlayerLayerInterface', org::allbinary::game::layer::RTSPlayerLayerInterface);
JR.register('org::allbinary::game::layer::RTSPlayerLayerInterface_jstatics', org::allbinary::game::layer::RTSPlayerLayerInterface_jstatics);
#jdeclare: getCapital_0 getRTSFormInput_0 add_1 getPlayerOwnedRTSLayers_0 implmentsArtificialIntelligenceCompositeInterface_0

