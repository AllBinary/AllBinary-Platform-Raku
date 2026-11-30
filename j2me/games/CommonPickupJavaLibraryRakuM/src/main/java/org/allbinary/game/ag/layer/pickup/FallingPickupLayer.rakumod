# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickupLayer;
need org::allbinary::game::tick::TickableInterface;
my $jci_FallingPickupLayer;
my $jsf_FallingPickupLayer__NAME = 'FallingPickupLayer';

class org::allbinary::game::ag::layer::pickup::FallingPickupLayer is org::allbinary::game::layer::pickup::PickupLayer does org::allbinary::game::tick::TickableInterface {

    submethod TWEAK() { $jci_FallingPickupLayer or org::allbinary::game::ag::layer::pickup::FallingPickupLayer.jclinit; }

    method jclinit() {
        return if $jci_FallingPickupLayer;
        $jci_FallingPickupLayer = True;
        org::allbinary::game::layer::pickup::PickupLayer.jclinit;
    }
    method jsget_NAME() is rw { $jci_FallingPickupLayer or org::allbinary::game::ag::layer::pickup::FallingPickupLayer.jclinit; $jsf_FallingPickupLayer__NAME }

    method initFields_FallingPickupLayer() {
        self;
    }
    method jinit_FallingPickupLayer_1($remoteInfo is copy) {
        self.jinit_PickupLayer_7($jsf_FallingPickupLayer__NAME, $remoteInfo, 0, JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY, JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0), JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 0, 0), JR.c('org::allbinary::view::ViewPosition').getInstanceD_0());
        self.initFields_FallingPickupLayer();
        self;
    }
    method processTick_1($allBinaryLayerManager is copy) {
        self.setPosition_3(self.jf_x, JR.arith('PLUS', self.jf_y, 1), self.jf_z);
    }
    method implmentsTickableInterface_0() {
        return True;
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::FallingPickupLayer', org::allbinary::game::ag::layer::pickup::FallingPickupLayer);

