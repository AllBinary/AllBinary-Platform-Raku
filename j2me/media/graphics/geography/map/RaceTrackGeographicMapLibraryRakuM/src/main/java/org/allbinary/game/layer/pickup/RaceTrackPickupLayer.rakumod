# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickupLayer;
my $jci_RaceTrackPickupLayer;
my $jsf_RaceTrackPickupLayer__NAME = 'RaceTrackPickupLayer';

class org::allbinary::game::layer::pickup::RaceTrackPickupLayer is org::allbinary::game::layer::pickup::PickupLayer {
    has $.jf_viewPositionEventHandler is rw = Any;

    submethod TWEAK() { $jci_RaceTrackPickupLayer or org::allbinary::game::layer::pickup::RaceTrackPickupLayer.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackPickupLayer;
        $jci_RaceTrackPickupLayer = True;
        org::allbinary::game::layer::pickup::PickupLayer.jclinit;
    }
    method jsget_NAME() is rw { $jci_RaceTrackPickupLayer or org::allbinary::game::layer::pickup::RaceTrackPickupLayer.jclinit; $jsf_RaceTrackPickupLayer__NAME }

    method initFields_RaceTrackPickupLayer() {
        $!jf_viewPositionEventHandler = JR.c('org::allbinary::view::event::ViewPositionEventHandler').getInstance_0();
        self;
    }
    method jinit_RaceTrackPickupLayer_0() {
        self.jinit_PickupLayer_7($jsf_RaceTrackPickupLayer__NAME, JR.c('org::allbinary::game::multiplayer::layer::RemoteInfo').jsget_REMOTE_INFO, 0, JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY, JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0), JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 0, 0), JR.c('org::allbinary::game::view::TileLayerPositionIntoViewPosition').new.jinit_TileLayerPositionIntoViewPosition_0());
        self.initFields_RaceTrackPickupLayer();
        self;
    }
    method setTiledLayer_1($tiledLayer is copy) {
        my $viewPosition = self.getViewPosition_0();
        $viewPosition.setTiledLayer_1($tiledLayer);
        $!jf_viewPositionEventHandler.addListener_1(self);
    }
    method setDestroyed_1($destroyed is copy) {
        self.org::allbinary::game::layer::pickup::PickupLayer::setDestroyed_1($destroyed);
        if (self.isDestroyed_0()) {
            $!jf_viewPositionEventHandler.removeListener_1(self);
        }
    }
}


JR.register('org::allbinary::game::layer::pickup::RaceTrackPickupLayer', org::allbinary::game::layer::pickup::RaceTrackPickupLayer);

