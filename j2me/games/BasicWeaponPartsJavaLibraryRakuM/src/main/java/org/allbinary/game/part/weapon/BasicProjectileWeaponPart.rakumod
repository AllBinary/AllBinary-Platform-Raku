# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::part::weapon::BasicWeaponPart;
my $jci_BasicProjectileWeaponPart;

class org::allbinary::game::part::weapon::BasicProjectileWeaponPart is org::allbinary::game::part::weapon::BasicWeaponPart {
    has $.jf_weaponLayerCircularStaticPool is rw = Any;

    submethod TWEAK() { $jci_BasicProjectileWeaponPart or org::allbinary::game::part::weapon::BasicProjectileWeaponPart.jclinit; }

    method jclinit() {
        return if $jci_BasicProjectileWeaponPart;
        $jci_BasicProjectileWeaponPart = True;
        org::allbinary::game::part::weapon::BasicWeaponPart.jclinit;
    }

    method initFields_BasicProjectileWeaponPart() {
        self;
    }
    method createBasicProjectileWeaponPart_2($animationInterface is copy, $weaponLayerCircularStaticPool is copy) {
        $jci_BasicProjectileWeaponPart or org::allbinary::game::part::weapon::BasicProjectileWeaponPart.jclinit;
        return JR.c('org::allbinary::game::part::weapon::BasicProjectileWeaponPart').new.jinit_BasicProjectileWeaponPart_6($animationInterface, JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER, $weaponLayerCircularStaticPool, JR.c('org::allbinary::game::combat::weapon::WeaponProperties').jsget_NULL_WEAPON_PROPERTIES, JR.c('org::allbinary::game::score::NoScoreable').getInstance_0(), JR.c('org::allbinary::graphics::RelativeRelationship').jsget_NULL_RELATIVE_RELATIONSHIP);
    }
    method jinit_BasicProjectileWeaponPart_6($animationInterface is copy, $sourceLayerInterface is copy, $weaponLayerCircularStaticPool is copy, $weaponProperties is copy, $scoreableInterface is copy, $relativeRelationship is copy) {
        self.jinit_BasicWeaponPart_5($animationInterface, $sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
        self.initFields_BasicProjectileWeaponPart();
        $!jf_weaponLayerCircularStaticPool = $weaponLayerCircularStaticPool;
        self;
    }
    method processScore_5($allbinaryLayerManager is copy, $angle is copy, $otherAngle is copy, $weaponProperties is copy, $scoreableInterface is copy) {
        my $weaponLayer = $!jf_weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(self.getOwnerLayerInterface_0(), self.jf_relativeRelationship.getX_0(), self.jf_relativeRelationship.getY_0(), self.jf_relativeRelationship.getZ_0(), $angle, $otherAngle, $weaponProperties, $scoreableInterface);
        $allbinaryLayerManager.append_1($weaponLayer);
    }
}


JR.register('org::allbinary::game::part::weapon::BasicProjectileWeaponPart', org::allbinary::game::part::weapon::BasicProjectileWeaponPart);

