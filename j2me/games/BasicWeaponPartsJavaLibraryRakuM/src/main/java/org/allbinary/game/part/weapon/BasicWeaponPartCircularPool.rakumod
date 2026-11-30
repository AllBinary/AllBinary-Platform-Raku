# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicWeaponPartCircularPool;
my $jsf_BasicWeaponPartCircularPool__NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = Any;

class org::allbinary::game::part::weapon::BasicWeaponPartCircularPool is java::lang::Object {
    has $.jf_basicWeaponPart is rw = Any;

    submethod TWEAK() { $jci_BasicWeaponPartCircularPool or org::allbinary::game::part::weapon::BasicWeaponPartCircularPool.jclinit; }

    method jclinit() {
        return if $jci_BasicWeaponPartCircularPool;
        $jci_BasicWeaponPartCircularPool = True;
        $jsf_BasicWeaponPartCircularPool__NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = JR.c('org::allbinary::game::part::weapon::BasicWeaponPartCircularPool').new.jinit_BasicWeaponPartCircularPool_0();
    }
    method jsget_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL() is rw { $jci_BasicWeaponPartCircularPool or org::allbinary::game::part::weapon::BasicWeaponPartCircularPool.jclinit; $jsf_BasicWeaponPartCircularPool__NULL_BASIC_WEAPON_PART_CIRCULAR_POOL }

    method initFields_BasicWeaponPartCircularPool() {
        $!jf_basicWeaponPart = JR.c('org::allbinary::game::part::weapon::BasicWeaponPart').jsget_NULL_BASIC_WEAPON_PART;
        self;
    }

    method jinit_BasicWeaponPartCircularPool_0() {
        self.jinit_Object_0();
        self.initFields_BasicWeaponPartCircularPool();
        self;
    }
    method init_1($basicWeaponPartFactoryInterface is copy) {
        $!jf_basicWeaponPart = $basicWeaponPartFactoryInterface.getInstance_0();
    }
    method getInstance_4($sourceLayerInterface is copy, $weaponProperties is copy, $scoreableInterface is copy, $relativeRelationship is copy) {
        $!jf_basicWeaponPart.init_4($sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
        return $!jf_basicWeaponPart;
    }
}


JR.register('org::allbinary::game::part::weapon::BasicWeaponPartCircularPool', org::allbinary::game::part::weapon::BasicWeaponPartCircularPool);

