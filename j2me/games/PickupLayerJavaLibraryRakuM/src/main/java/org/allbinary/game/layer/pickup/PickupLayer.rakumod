# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer;
need org::allbinary::game::layer::pickup::PickedUpLayerInterface;
need org::allbinary::game::layer::pickup::PickupableInterface;
my $jci_PickupLayer;

class org::allbinary::game::layer::pickup::PickupLayer is org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer does org::allbinary::game::layer::pickup::PickedUpLayerInterface does org::allbinary::game::layer::pickup::PickupableInterface {
    has $.jf_pickedUpLayerInterfaceFactoryInterface is rw = Any;
    has $.jf_destroyed is rw = False;
    has $.jf_animationInterface is rw = Any;

    submethod TWEAK() { $jci_PickupLayer or org::allbinary::game::layer::pickup::PickupLayer.jclinit; }

    method jclinit() {
        return if $jci_PickupLayer;
        $jci_PickupLayer = True;
        org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer.jclinit;
    }

    method initFields_PickupLayer() {
        $!jf_pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY;
        $!jf_animationInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        self;
    }
    method jinit_PickupLayer_7($name is copy, $remoteInfo is copy, $total is copy, $pickedUpLayerInterfaceFactoryInterface is copy, $animationInterface is copy, $rectangle is copy, $viewPosition is copy) {
        self.jinit_MultiPlayerGameLayer_5($remoteInfo, JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0().jf_NONE_ARRAY, $name, $rectangle, $viewPosition);
        self.initFields_PickupLayer();
        self.setCollidableInferface_1(JR.c('org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory').getInstance_0().createBehavior_0());
        self.setLayerWidth_1(10);
        self.setLayerHeight_1(10);
        self.init_2($pickedUpLayerInterfaceFactoryInterface, $animationInterface);
        self;
    }
    method init_2($pickedUpLayerInterfaceFactoryInterface is copy, $animationInterface is copy) {
        $!jf_pickedUpLayerInterfaceFactoryInterface = $pickedUpLayerInterfaceFactoryInterface;
        $!jf_animationInterface = $animationInterface;
        self.setDestroyed_1(False);
    }
    method initXYZ_3($x is copy, $y is copy, $z is copy) {
        self.setPosition_3($x, $y, $z);
    }
    method paint_1($graphics is copy) {
        my $viewPosition = self.getViewPosition_0();
        my $viewX = $viewPosition.getX_0();
        my $viewY = $viewPosition.getY_0();
        $!jf_animationInterface.paintXY_3($graphics, $viewX, $viewY);
    }
    method paintThreed_1($graphics is copy) {
        my $viewPosition = self.getViewPosition_0();
        my $viewX = $viewPosition.getX_0();
        my $viewY = $viewPosition.getY_0();
        $!jf_animationInterface.paintThreedXYZ_4($graphics, $viewX, $viewY, 3);
    }
    method getPickedUpLayerInterfaceFactoryInterface_0() {
        return $!jf_pickedUpLayerInterfaceFactoryInterface;
    }
    method setPickedUp_0() {
        self.setDestroyed_1(True);
    }
    method isDestroyed_0() {
        return $!jf_destroyed;
    }
    method setDestroyed_1($destroyed is copy) {
        $!jf_destroyed = $destroyed;
        if (self.isDestroyed_0()) {
            JR.c('org::allbinary::game::combat::destroy::DestroyedLayerProcessor').getInstance_0().add_1(self);
        }
    }
    method damage_2($damage is copy, $damageType is copy) {
    }
    method getDamage_1($damageType is copy) {
        return 0;
    }
    multi method set_1($gl is copy where { !.defined || JR.instanceOf($_, JR.c('javax::microedition::khronos::opengles::GL')) }) {
        my $openGLSurfaceChangedInterface = $!jf_animationInterface;
        $openGLSurfaceChangedInterface.set_1($gl);
    }
}


JR.register('org::allbinary::game::layer::pickup::PickupLayer', org::allbinary::game::layer::pickup::PickupLayer);

