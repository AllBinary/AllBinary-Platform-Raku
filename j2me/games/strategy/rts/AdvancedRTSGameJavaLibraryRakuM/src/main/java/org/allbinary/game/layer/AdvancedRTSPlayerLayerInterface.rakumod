# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::RTSPlayerLayerInterface;
my $jci_AdvancedRTSPlayerLayerInterface;

role org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface does org::allbinary::game::layer::RTSPlayerLayerInterface {
}

class org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AdvancedRTSPlayerLayerInterface;
        $jci_AdvancedRTSPlayerLayerInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface', org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface);
JR.register('org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface_jstatics', org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface_jstatics);
#jdeclare: getAdvancedPlayerOwnedRTSLayers_0 isLocalPlayer_0 getGameType_0 getDecalBasicColor_0

