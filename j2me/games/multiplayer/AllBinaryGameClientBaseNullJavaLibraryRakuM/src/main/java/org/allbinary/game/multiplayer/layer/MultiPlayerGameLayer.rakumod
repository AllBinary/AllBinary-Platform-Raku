# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer;
need org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface;
my $jci_MultiPlayerGameLayer;

class org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer is org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer does org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface {

    submethod TWEAK() { $jci_MultiPlayerGameLayer or org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer.jclinit; }

    method jclinit() {
        return if $jci_MultiPlayerGameLayer;
        $jci_MultiPlayerGameLayer = True;
        org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer.jclinit;
    }

    method initFields_MultiPlayerGameLayer() {
        self;
    }
    method jinit_MultiPlayerGameLayer_5($remoteInfo is copy, $groupInterface is copy, $name is copy, $layerInfo is copy, $viewPosition is copy) {
        self.jinit_CollidableDestroyableDamageableLayer_4($groupInterface, $name, $layerInfo, $viewPosition);
        self.initFields_MultiPlayerGameLayer();
        self;
    }
    method getMultiplayerBehavior_0() {
        return JR.c('org::allbinary::game::multiplayer::layer::MultiplayerBehavior').jsget_NULL_MULTIPLAYER_BEHAVIOR;
    }
    method setPingInfo_1($show is copy) {
    }
    method setFiring_1($firing is copy) {
    }
    method getFiring_0() {
        return 0;
    }
}


JR.register('org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer', org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer);

