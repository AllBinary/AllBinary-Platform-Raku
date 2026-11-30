# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::weapon::WeaponLayer;
my $jci_DamageWeaponLayer;

class org::allbinary::game::layer::weapon::DamageWeaponLayer is org::allbinary::game::layer::weapon::WeaponLayer {

    submethod TWEAK() { $jci_DamageWeaponLayer or org::allbinary::game::layer::weapon::DamageWeaponLayer.jclinit; }

    method jclinit() {
        return if $jci_DamageWeaponLayer;
        $jci_DamageWeaponLayer = True;
        org::allbinary::game::layer::weapon::WeaponLayer.jclinit;
    }

    method initFields_DamageWeaponLayer() {
        self;
    }
    method jinit_DamageWeaponLayer_11($name is copy, $remoteInfo is copy, $movement is copy, $animationInterface is copy, $destroyedAnimationInterface is copy, $rectangle is copy, $viewPosition is copy, $username is copy, $actorSessionId is copy, $id is copy, $multiPlayerType is copy) {
        self.jinit_WeaponLayer_8($name, $remoteInfo, $multiPlayerType, $movement, $animationInterface, $destroyedAnimationInterface, $rectangle, $viewPosition);
        self.initFields_DamageWeaponLayer();
        self.setCollidableInferface_1(JR.c('org::allbinary::game::layer::weapon::CollidableDamageWeaponBehavior').new.jinit_CollidableDamageWeaponBehavior_1(True));
        self;
    }
}


JR.register('org::allbinary::game::layer::weapon::DamageWeaponLayer', org::allbinary::game::layer::weapon::DamageWeaponLayer);

