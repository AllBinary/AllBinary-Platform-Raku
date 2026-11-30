# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase;
my $jci_PickedUpLayerInterfaceFactory;

class org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory is org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase {
    has $.jf_pickedUpLayerType is rw = Any;
    has $.jf_iconLayer is rw = Any;
    has $.jf_animationInterface is rw = Any;

    submethod TWEAK() { $jci_PickedUpLayerInterfaceFactory or org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_PickedUpLayerInterfaceFactory;
        $jci_PickedUpLayerInterfaceFactory = True;
        org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase.jclinit;
    }

    method initFields_PickedUpLayerInterfaceFactory() {
        self;
    }
    method jinit_PickedUpLayerInterfaceFactory_3($pickeUpLayerType is copy, $iconLayer is copy, $animationInterface is copy) {
        self.jinit_PickedUpLayerInterfaceFactoryBase_0();
        self.initFields_PickedUpLayerInterfaceFactory();
        $!jf_pickedUpLayerType = $pickeUpLayerType;
        $!jf_animationInterface = $animationInterface;
        $!jf_iconLayer = $iconLayer;
        self;
    }
    method getIconLayer_0() {
        return $!jf_iconLayer;
    }
    method getAnimationInterface_0() {
        return $!jf_animationInterface;
    }
    method getPickedUpLayerType_0() {
        return $!jf_pickedUpLayerType;
    }
}


JR.register('org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory', org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory);

