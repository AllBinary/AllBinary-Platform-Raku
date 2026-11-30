# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerFactoryInterface;
my $jci_FallingPickupLayerFactory;

class org::allbinary::game::ag::layer::pickup::FallingPickupLayerFactory is java::lang::Object does org::allbinary::layer::AllBinaryLayerFactoryInterface {

    submethod TWEAK() { $jci_FallingPickupLayerFactory or org::allbinary::game::ag::layer::pickup::FallingPickupLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_FallingPickupLayerFactory;
        $jci_FallingPickupLayerFactory = True;
    }

    method initFields_FallingPickupLayerFactory() {
        self;
    }

    method jinit_FallingPickupLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_FallingPickupLayerFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::ag::layer::pickup::FallingPickupLayer').new.jinit_FallingPickupLayer_1(JR.c('org::allbinary::game::multiplayer::layer::RemoteInfo').jsget_REMOTE_INFO);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::FallingPickupLayerFactory', org::allbinary::game::ag::layer::pickup::FallingPickupLayerFactory);

