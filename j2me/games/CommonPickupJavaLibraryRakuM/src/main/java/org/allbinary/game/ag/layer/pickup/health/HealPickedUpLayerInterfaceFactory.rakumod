# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory;
need org::allbinary::game::layer::pickup::PickupProcessorInterface;
my $jci_HealPickedUpLayerInterfaceFactory;
my $jsf_HealPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = Any;

class org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory is org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory does org::allbinary::game::layer::pickup::PickupProcessorInterface {
    has $.jf_pool is rw = Any;

    submethod TWEAK() { $jci_HealPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_HealPickedUpLayerInterfaceFactory;
        $jci_HealPickedUpLayerInterfaceFactory = True;
        org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory.jclinit;
        $jsf_HealPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY;
    }
    method jsget_pickedUpLayerInterfaceFactoryInterface() is rw { $jci_HealPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory.jclinit; $jsf_HealPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface }

    method initFields_HealPickedUpLayerInterfaceFactory() {
        $!jf_pool = JR.c('org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool').new.jinit_HealLayerCircularStaticPool_2(JR.c('org::allbinary::game::ag::layer::pickup::health::HealLayerFactory').new.jinit_HealLayerFactory_0(), 1);
        self;
    }
    method init_0() {
        $jci_HealPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory.jclinit;
        $jsf_HealPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory').new.jinit_HealPickedUpLayerInterfaceFactory_0();
    }
    method jinit_HealPickedUpLayerInterfaceFactory_0() {
        self.jinit_PickedUpLayerInterfaceFactory_3(JR.c('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory').getInstance_0().jf_HEAL, JR.c('org::allbinary::game::layer::pickup::IconLayerFactory').getInstance_3(JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::pickup::health::HealthResources').getInstance_0().jf_RESOURCE).getInstance_1(0), 10, 10), JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::pickup::health::HealthResources').getInstance_0().jf_RESOURCE).getInstance_1(0));
        self.initFields_HealPickedUpLayerInterfaceFactory();
        self;
    }
    method getTotal_0() {
        return 1;
    }
    method getInstance_0() {
        $jci_HealPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory.jclinit;
        return $jsf_HealPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface;
    }
    method process_1($sourceLayerInterface is copy) {
        $!jf_pool.visit_1($sourceLayerInterface);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory', org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory);

