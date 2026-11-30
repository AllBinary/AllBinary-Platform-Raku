# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon
use v6.d;
need JR;
need java::lang::Object;
my $jci_WeaponLayerArrayLayerCircularStaticPool;
my $jsf_WeaponLayerArrayLayerCircularStaticPool__instance = Any;

class org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool is java::lang::Object {
    has $.jf_MAX is rw = 0;
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_WEAPONLAYER_ARRAY is rw = Any;
    has $.jf_TWO_WEAPONLAYER_ARRAY is rw = Any;
    has $.jf_THREE_WEAPONLAYER_ARRAY is rw = Any;

    submethod TWEAK() { $jci_WeaponLayerArrayLayerCircularStaticPool or org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool.jclinit; }

    method jclinit() {
        return if $jci_WeaponLayerArrayLayerCircularStaticPool;
        $jci_WeaponLayerArrayLayerCircularStaticPool = True;
        $jsf_WeaponLayerArrayLayerCircularStaticPool__instance = JR.c('org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool').new.jinit_WeaponLayerArrayLayerCircularStaticPool_0();
    }
    method jsget_instance() is rw { $jci_WeaponLayerArrayLayerCircularStaticPool or org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool.jclinit; $jsf_WeaponLayerArrayLayerCircularStaticPool__instance }

    method initFields_WeaponLayerArrayLayerCircularStaticPool() {
        $!jf_MAX = 5;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_MAX);
        $!jf_WEAPONLAYER_ARRAY = JR.newArray(JR.i32($!jf_MAX * 2), Any);
        $!jf_TWO_WEAPONLAYER_ARRAY = JR.newArray($!jf_MAX, Any);
        $!jf_THREE_WEAPONLAYER_ARRAY = JR.newArray($!jf_MAX, Any);
        self;
    }

    method jinit_WeaponLayerArrayLayerCircularStaticPool_0() {
        self.jinit_Object_0();
        self.initFields_WeaponLayerArrayLayerCircularStaticPool();
        self;
    }
    method getInstance_0() {
        $jci_WeaponLayerArrayLayerCircularStaticPool or org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool.jclinit;
        return $jsf_WeaponLayerArrayLayerCircularStaticPool__instance;
    }
    method init_0() {
        {
            my $index = 0;
            loop (; ($index < $!jf_MAX); JR.inc('INT', $index, 1)) {
            $!jf_WEAPONLAYER_ARRAY[$index] = JR.newArray(1, Any);
            $!jf_TWO_WEAPONLAYER_ARRAY[$index] = JR.newArray(2, Any);
            $!jf_THREE_WEAPONLAYER_ARRAY[$index] = JR.newArray(3, Any);
        }
        }
        $!jf_WEAPONLAYER_ARRAY = $!jf_WEAPONLAYER_ARRAY;
        $!jf_TWO_WEAPONLAYER_ARRAY = $!jf_TWO_WEAPONLAYER_ARRAY;
        $!jf_THREE_WEAPONLAYER_ARRAY = $!jf_THREE_WEAPONLAYER_ARRAY;
    }
    method getWeaponLayerArrays_1($size is copy) {
        if (($size == 1)) {
            return $!jf_WEAPONLAYER_ARRAY;
        } elsif (($size == 2)) {
            return $!jf_TWO_WEAPONLAYER_ARRAY;
        } elsif (($size == 3)) {
            return $!jf_THREE_WEAPONLAYER_ARRAY;
        }
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getInstanceArray_1($size is copy) {
        my $weaponLayerArray = self.getWeaponLayerArrays_1($size)[$!jf_circularIndexUtil.getIndex_0()];
        $!jf_circularIndexUtil.next_0();
        return $weaponLayerArray;
    }
}


JR.register('org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool', org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool);

