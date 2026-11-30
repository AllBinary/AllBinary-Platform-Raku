# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::part::weapon::BasicWeaponPart;
my $jci_ArcedMultiBeamWeaponPart;

class org::allbinary::game::part::weapon::ArcedMultiBeamWeaponPart is org::allbinary::game::part::weapon::BasicWeaponPart {
    has $.jf_weaponLayerCircularStaticPool is rw = Any;
    has $.jf_total is rw = 0;
    has $.jf_TOTAL_ANGLE is rw = 0;

    submethod TWEAK() { $jci_ArcedMultiBeamWeaponPart or org::allbinary::game::part::weapon::ArcedMultiBeamWeaponPart.jclinit; }

    method jclinit() {
        return if $jci_ArcedMultiBeamWeaponPart;
        $jci_ArcedMultiBeamWeaponPart = True;
        org::allbinary::game::part::weapon::BasicWeaponPart.jclinit;
    }

    method initFields_ArcedMultiBeamWeaponPart() {
        $!jf_TOTAL_ANGLE = JR.d2i(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE);
        self;
    }
    method jinit_ArcedMultiBeamWeaponPart_7($animationInterface is copy, $sourceLayerInterface is copy, $weaponLayerCircularStaticPool is copy, $total is copy, $weaponProperties is copy, $scoreableInterface is copy, $relativeRelationship is copy) {
        self.jinit_BasicWeaponPart_5($animationInterface, $sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
        self.initFields_ArcedMultiBeamWeaponPart();
        $!jf_total = $total;
        $!jf_weaponLayerCircularStaticPool = $weaponLayerCircularStaticPool;
        self;
    }
    method processScore_5($allbinaryLayerManager is copy, $angle is copy, $otherAngle is copy, $weaponProperties is copy, $scoreableInterface is copy) {
        my $increment = JR.i16((JR.idiv((JR.i32($!jf_total - 1)), $!jf_TOTAL_ANGLE)));
        my $minAngle = JR.i16((JR.i32($angle - (JR.shr((JR.i32($increment * $!jf_total)), 1)))));
        my $next = 0;
        my $weaponLayer = Any;
        {
            my $index = 0;
            loop (; ($index < $!jf_total); JR.inc('INT', $index, 1)) {
            $weaponLayer = $!jf_weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(self.getOwnerLayerInterface_0(), self.jf_relativeRelationship.getX_0(), self.jf_relativeRelationship.getY_0(), 0, (JR.i32($minAngle + $increment)), $otherAngle, $weaponProperties, $scoreableInterface);
            $allbinaryLayerManager.append_1($weaponLayer);
            $next = JR.i32($next + $increment);
        }
        }
    }
}


JR.register('org::allbinary::game::part::weapon::ArcedMultiBeamWeaponPart', org::allbinary::game::part::weapon::ArcedMultiBeamWeaponPart);

