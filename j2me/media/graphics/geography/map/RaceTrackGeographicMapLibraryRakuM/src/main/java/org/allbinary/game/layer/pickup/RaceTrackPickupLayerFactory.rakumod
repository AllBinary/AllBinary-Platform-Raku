# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerFactoryInterface;
my $jci_RaceTrackPickupLayerFactory;

class org::allbinary::game::layer::pickup::RaceTrackPickupLayerFactory is java::lang::Object does org::allbinary::layer::AllBinaryLayerFactoryInterface {

    submethod TWEAK() { $jci_RaceTrackPickupLayerFactory or org::allbinary::game::layer::pickup::RaceTrackPickupLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackPickupLayerFactory;
        $jci_RaceTrackPickupLayerFactory = True;
    }

    method initFields_RaceTrackPickupLayerFactory() {
        self;
    }

    method jinit_RaceTrackPickupLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_RaceTrackPickupLayerFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::layer::pickup::RaceTrackPickupLayer').new.jinit_RaceTrackPickupLayer_0();
    }
}


JR.register('org::allbinary::game::layer::pickup::RaceTrackPickupLayerFactory', org::allbinary::game::layer::pickup::RaceTrackPickupLayerFactory);

