# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerCircularPool;
my $jci_WeaponLayerCircularPool;

class org::allbinary::game::layer::weapon::WeaponLayerCircularPool is org::allbinary::layer::AllBinaryLayerCircularPool {

    submethod TWEAK() { $jci_WeaponLayerCircularPool or org::allbinary::game::layer::weapon::WeaponLayerCircularPool.jclinit; }

    method jclinit() {
        return if $jci_WeaponLayerCircularPool;
        $jci_WeaponLayerCircularPool = True;
        org::allbinary::layer::AllBinaryLayerCircularPool.jclinit;
    }

    method initFields_WeaponLayerCircularPool() {
        self;
    }
    method jinit_WeaponLayerCircularPool_0() {
        self.jinit_AllBinaryLayerCircularPool_0();
        self.initFields_WeaponLayerCircularPool();
        self;
    }
    method getInstanceWeaponLayer_8($sourceLayerInterface is copy, $x is copy, $y is copy, $z is copy, $angle is copy, $otherAngle is copy, $weaponProperties is copy, $scoreable is copy) {
        my $weaponLayer = self.org::allbinary::layer::AllBinaryLayerCircularPool::getNextInstance_0();
        $weaponLayer.initXYZ_3($x, $y, $z);
        $weaponLayer.init_5($sourceLayerInterface, $angle, $otherAngle, $weaponProperties, $scoreable);
        return $weaponLayer;
    }
}


JR.register('org::allbinary::game::layer::weapon::WeaponLayerCircularPool', org::allbinary::game::layer::weapon::WeaponLayerCircularPool);

