# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::weapon::WeaponLayer;
my $jci_SimpleWeaponLayer;

class org::allbinary::game::layer::weapon::SimpleWeaponLayer is org::allbinary::game::layer::weapon::WeaponLayer {

    submethod TWEAK() { $jci_SimpleWeaponLayer or org::allbinary::game::layer::weapon::SimpleWeaponLayer.jclinit; }

    method jclinit() {
        return if $jci_SimpleWeaponLayer;
        $jci_SimpleWeaponLayer = True;
        org::allbinary::game::layer::weapon::WeaponLayer.jclinit;
    }

    method initFields_SimpleWeaponLayer() {
        self;
    }
    method createDestroyed_0() {
        $jci_SimpleWeaponLayer or org::allbinary::game::layer::weapon::SimpleWeaponLayer.jclinit;
        return JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().getProcedural_1(JR.c('org::allbinary::game::combat::damage::ExplosionResources').getInstance_0().jf_THIRD_EXPLOSION_RESOURCE).getInstanceAnimation_1(JR.c('org::allbinary::animation::NullIndexedAnimationFactory').getFactoryInstance_0().getInstance_1(0));
    }
    method jinit_SimpleWeaponLayer_8($name is copy, $remoteInfo is copy, $multiPlayerType is copy, $movement is copy, $animationInterface is copy, $destroyedAnimationInterface is copy, $rectangle is copy, $viewPosition is copy) {
        self.jinit_WeaponLayer_8($name, $remoteInfo, $multiPlayerType, $movement, $animationInterface, $destroyedAnimationInterface, $rectangle, $viewPosition);
        self.initFields_SimpleWeaponLayer();
        self.setCollidableInferface_1(JR.c('org::allbinary::game::layer::weapon::CollidableWeaponBehavior').new.jinit_CollidableWeaponBehavior_1(True));
        self;
    }
}


JR.register('org::allbinary::game::layer::weapon::SimpleWeaponLayer', org::allbinary::game::layer::weapon::SimpleWeaponLayer);

