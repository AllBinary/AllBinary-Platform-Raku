# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::part::weapon::BasicWeaponPart;
my $jci_StraightMultiProjectileWeaponPart;

class org::allbinary::game::part::weapon::StraightMultiProjectileWeaponPart is org::allbinary::game::part::weapon::BasicWeaponPart {
    has $.jf_weaponLayerCircularStaticPool is rw = Any;
    has $.jf_total is rw = 0;
    has $.jf_noDecimalTrigTable is rw = Any;

    submethod TWEAK() { $jci_StraightMultiProjectileWeaponPart or org::allbinary::game::part::weapon::StraightMultiProjectileWeaponPart.jclinit; }

    method jclinit() {
        return if $jci_StraightMultiProjectileWeaponPart;
        $jci_StraightMultiProjectileWeaponPart = True;
        org::allbinary::game::part::weapon::BasicWeaponPart.jclinit;
    }

    method initFields_StraightMultiProjectileWeaponPart() {
        $!jf_noDecimalTrigTable = JR.c('org::allbinary::math::NoDecimalTrigTable').getInstance_0();
        self;
    }
    method createStraightMultiProjectileWeaponPart_2($animationInterface is copy, $weaponLayerCircularStaticPool is copy) {
        $jci_StraightMultiProjectileWeaponPart or org::allbinary::game::part::weapon::StraightMultiProjectileWeaponPart.jclinit;
        return JR.c('org::allbinary::game::part::weapon::StraightMultiProjectileWeaponPart').new.jinit_StraightMultiProjectileWeaponPart_7($animationInterface, JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER, $weaponLayerCircularStaticPool, 2, JR.c('org::allbinary::game::combat::weapon::WeaponProperties').jsget_NULL_WEAPON_PROPERTIES, JR.c('org::allbinary::game::score::NoScoreable').getInstance_0(), JR.c('org::allbinary::graphics::RelativeRelationship').jsget_NULL_RELATIVE_RELATIONSHIP);
    }
    method jinit_StraightMultiProjectileWeaponPart_7($animationInterface is copy, $sourceLayerInterface is copy, $weaponLayerCircularStaticPool is copy, $total is copy, $weaponProperties is copy, $scoreableInterface is copy, $relativeRelationship is copy) {
        self.jinit_BasicWeaponPart_5($animationInterface, $sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
        self.initFields_StraightMultiProjectileWeaponPart();
        $!jf_total = $total;
        $!jf_weaponLayerCircularStaticPool = $weaponLayerCircularStaticPool;
        self;
    }
    method processScore_5($allbinaryLayerManager is copy, $angle is copy, $otherAngle is copy, $weaponProperties is copy, $scoreableInterface is copy) {
        my $sourceLayerInterface = self.getOwnerLayerInterface_0();
        my $reducedWidth = (JR.idiv(JR.i32($sourceLayerInterface.getWidth_0() * 8), 10));
        my $halfWidth = (JR.shr($reducedWidth, 1));
        my $x = self.jf_relativeRelationship.getX_0();
        my $y = self.jf_relativeRelationship.getY_0();
        my $sine = 0;
        my $beamX = 0;
        my $cosine = 0;
        my $beamY = 0;
        my $weaponLayer = Any;
        my $increment = JR.idiv($reducedWidth, (JR.i32($!jf_total - 1)));
        my $next = JR.i32(-$halfWidth);
        {
            my $index = 0;
            loop (; ($index < $!jf_total); JR.inc('INT', $index, 1)) {
            $sine = (JR.i64($next * $!jf_noDecimalTrigTable.sin_1($angle)));
            $beamX = JR.i32((JR.ldiv($sine, $!jf_noDecimalTrigTable.jf_SCALE)));
            $cosine = (JR.i64($next * $!jf_noDecimalTrigTable.cos_1($angle)));
            $beamY = JR.i32(-JR.i32((JR.ldiv($cosine, $!jf_noDecimalTrigTable.jf_SCALE))));
            $weaponLayer = $!jf_weaponLayerCircularStaticPool.getInstanceWeaponLayer_8($sourceLayerInterface, JR.i32($x + $beamX), JR.i32($y + $beamY), 0, $angle, $otherAngle, $weaponProperties, $scoreableInterface);
            $allbinaryLayerManager.append_1($weaponLayer);
            $next = JR.i32($next + $increment);
        }
        }
    }
}


JR.register('org::allbinary::game::part::weapon::StraightMultiProjectileWeaponPart', org::allbinary::game::part::weapon::StraightMultiProjectileWeaponPart);

