# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
my $jci_DecalAnimationInterfaceFactory;
my $jsf_DecalAnimationInterfaceFactory__instance = Any;

class org::allbinary::game::layer::unit::DecalAnimationInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_DecalAnimationInterfaceFactory or org::allbinary::game::layer::unit::DecalAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_DecalAnimationInterfaceFactory;
        $jci_DecalAnimationInterfaceFactory = True;
        $jsf_DecalAnimationInterfaceFactory__instance = JR.c('org::allbinary::game::layer::unit::DecalAnimationInterfaceFactory').new.jinit_DecalAnimationInterfaceFactory_0();
    }
    method jsget_instance() is rw { $jci_DecalAnimationInterfaceFactory or org::allbinary::game::layer::unit::DecalAnimationInterfaceFactory.jclinit; $jsf_DecalAnimationInterfaceFactory__instance }

    method initFields_DecalAnimationInterfaceFactory() {
        self;
    }

    method jinit_DecalAnimationInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_DecalAnimationInterfaceFactory();
        self;
    }
    method getInstance_0() {
        $jci_DecalAnimationInterfaceFactory or org::allbinary::game::layer::unit::DecalAnimationInterfaceFactory.jclinit;
        return $jsf_DecalAnimationInterfaceFactory__instance;
    }
    method getAnimationFactory_2($basicGameResources is copy, $basicColor is copy) {
        my $animationInterfaceFactoryInterface = Any;
        if ((JR.same($basicColor, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED))) {
            $animationInterfaceFactoryInterface = JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1($basicGameResources.jf_RESOURCE);
        } else {
            $animationInterfaceFactoryInterface = JR.c('org::allbinary::animation::NullRotationAnimationFactory').getFactoryInstance_0();
        }
        return $animationInterfaceFactoryInterface;
    }
}


JR.register('org::allbinary::game::layer::unit::DecalAnimationInterfaceFactory', org::allbinary::game::layer::unit::DecalAnimationInterfaceFactory);

