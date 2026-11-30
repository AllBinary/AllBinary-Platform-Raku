# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory;
need org::allbinary::game::layer::pickup::PickupProcessorInterface;
my $jci_LifePickedUpLayerInterfaceFactory;
my $jsf_LifePickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = Any;

class org::allbinary::game::ag::layer::pickup::life::LifePickedUpLayerInterfaceFactory is org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory does org::allbinary::game::layer::pickup::PickupProcessorInterface {
    has $.jf_pool is rw = Any;

    submethod TWEAK() { $jci_LifePickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::life::LifePickedUpLayerInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_LifePickedUpLayerInterfaceFactory;
        $jci_LifePickedUpLayerInterfaceFactory = True;
        org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory.jclinit;
        $jsf_LifePickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY;
    }
    method jsget_pickedUpLayerInterfaceFactoryInterface() is rw { $jci_LifePickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::life::LifePickedUpLayerInterfaceFactory.jclinit; $jsf_LifePickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface }

    method initFields_LifePickedUpLayerInterfaceFactory() {
        $!jf_pool = JR.c('org::allbinary::game::ag::layer::pickup::life::LifeLayerCircularStaticPool').new.jinit_LifeLayerCircularStaticPool_2(JR.c('org::allbinary::game::ag::layer::pickup::life::LifeLayerFactory').new.jinit_LifeLayerFactory_0(), 1);
        self;
    }
    method init_0() {
        $jci_LifePickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::life::LifePickedUpLayerInterfaceFactory.jclinit;
        $jsf_LifePickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::ag::layer::pickup::life::LifePickedUpLayerInterfaceFactory').new.jinit_LifePickedUpLayerInterfaceFactory_0();
    }
    method jinit_LifePickedUpLayerInterfaceFactory_0() {
        self.jinit_PickedUpLayerInterfaceFactory_3(JR.c('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory').getInstance_0().jf_LIFE, JR.c('org::allbinary::game::layer::pickup::IconLayerFactory').getInstance_3(JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::pickup::life::LifeResources').getInstance_0().jf_RESOURCE).getInstance_1(0), 10, 10), JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::pickup::life::LifeResources').getInstance_0().jf_RESOURCE).getInstance_1(0));
        self.initFields_LifePickedUpLayerInterfaceFactory();
        self;
    }
    method getTotal_0() {
        return 1;
    }
    method getInstance_0() {
        $jci_LifePickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::life::LifePickedUpLayerInterfaceFactory.jclinit;
        return $jsf_LifePickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface;
    }
    method process_1($sourceLayerInterface is copy) {
        $!jf_pool.visit_1($sourceLayerInterface);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::life::LifePickedUpLayerInterfaceFactory', org::allbinary::game::ag::layer::pickup::life::LifePickedUpLayerInterfaceFactory);

