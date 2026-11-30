# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory;
my $jci_MineCountedPickedUpLayerInterfaceFactory;
my $jsf_MineCountedPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = Any;

class org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory is org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory {
    has $.jf_weaponLayerCircularStaticPool is rw = Any;
    has $.jf_weaponProperties is rw = Any;
    has $.jf_smallIntegerSingletonFactory is rw = Any;

    submethod TWEAK() { $jci_MineCountedPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_MineCountedPickedUpLayerInterfaceFactory;
        $jci_MineCountedPickedUpLayerInterfaceFactory = True;
        org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory.jclinit;
        $jsf_MineCountedPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY;
    }
    method jsget_pickedUpLayerInterfaceFactoryInterface() is rw { $jci_MineCountedPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory.jclinit; $jsf_MineCountedPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface }

    method initFields_MineCountedPickedUpLayerInterfaceFactory() {
        $!jf_weaponLayerCircularStaticPool = JR.c('org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool').getInstance_0();
        $!jf_weaponProperties = JR.c('org::allbinary::game::combat::weapon::WeaponProperties').new.jinit_WeaponProperties_5(JR.i64(-1), JR.i64(-1), 0, 8000, JR.i16(10));
        $!jf_smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        self;
    }
    method init_0() {
        $jci_MineCountedPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory.jclinit;
        $jsf_MineCountedPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory').new.jinit_MineCountedPickedUpLayerInterfaceFactory_0();
    }
    method jinit_MineCountedPickedUpLayerInterfaceFactory_0() {
        self.jinit_CountedPickedUpLayerInterfaceFactory_3(JR.c('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory').getInstance_0().jf_MINE, JR.c('org::allbinary::game::layer::pickup::IconLayerFactory').getInstance_3(JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources').getInstance_0().jf_DROP_ICON_RESOURCE).getInstance_1(0), 10, 10), JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources').getInstance_0().jf_DROP_RESOURCE).getInstance_1(0));
        self.initFields_MineCountedPickedUpLayerInterfaceFactory();
        self;
    }
    method getInstance_0() {
        $jci_MineCountedPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory.jclinit;
        return $jsf_MineCountedPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface;
    }
    method getTotal_0() {
        return 3;
    }
    method getNextInstance_4($hashtable is copy, $x is copy, $y is copy, $z is copy) {
        my $sourceLayerInterface = $hashtable.get_1($!jf_smallIntegerSingletonFactory.getAt_1(0));
        my $angle = $hashtable.get_1($!jf_smallIntegerSingletonFactory.getAt_1(1));
        my $scoreableInterface = $sourceLayerInterface;
        return $!jf_weaponLayerCircularStaticPool.getInstanceWeaponLayer_8($sourceLayerInterface, $x, $y, $z, $angle.intValue_0(), 0, $!jf_weaponProperties, $scoreableInterface);
    }
}


JR.register('org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory', org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory);

