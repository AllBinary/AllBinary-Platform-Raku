# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory;
need org::allbinary::game::layer::pickup::PickupProcessorInterface;
my $jci_Points20kPickedUpLayerInterfaceFactory;
my $jsf_Points20kPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = Any;

class org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory is org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory does org::allbinary::game::layer::pickup::PickupProcessorInterface {
    has $.jf_pool is rw = Any;

    submethod TWEAK() { $jci_Points20kPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_Points20kPickedUpLayerInterfaceFactory;
        $jci_Points20kPickedUpLayerInterfaceFactory = True;
        org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory.jclinit;
        $jsf_Points20kPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY;
    }
    method jsget_pickedUpLayerInterfaceFactoryInterface() is rw { $jci_Points20kPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory.jclinit; $jsf_Points20kPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface }

    method initFields_Points20kPickedUpLayerInterfaceFactory() {
        $!jf_pool = JR.c('org::allbinary::game::ag::layer::pickup::points::PointsLayerCircularStaticPool').new.jinit_PointsLayerCircularStaticPool_2(JR.c('org::allbinary::game::ag::layer::pickup::points::PointsLayerFactory').new.jinit_PointsLayerFactory_1(JR.i32(JR.c('org::allbinary::game::configuration::GameConfigurationUtil').getInstance_0().getCompetitionValue_0() * 20000)), 1);
        self;
    }
    method init_0() {
        $jci_Points20kPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory.jclinit;
        $jsf_Points20kPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface = JR.c('org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory').new.jinit_Points20kPickedUpLayerInterfaceFactory_0();
    }
    method jinit_Points20kPickedUpLayerInterfaceFactory_0() {
        self.jinit_PickedUpLayerInterfaceFactory_3(JR.c('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory').getInstance_0().jf_POINTS, JR.c('org::allbinary::game::layer::pickup::IconLayerFactory').getInstance_3(JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::pickup::points::PointsResources').getInstance_0().jf_RESOURCE_2).getInstance_1(0), 10, 10), JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::pickup::points::PointsResources').getInstance_0().jf_RESOURCE_2).getInstance_1(0));
        self.initFields_Points20kPickedUpLayerInterfaceFactory();
        self;
    }
    method getTotal_0() {
        return 1;
    }
    method getInstance_0() {
        $jci_Points20kPickedUpLayerInterfaceFactory or org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory.jclinit;
        return $jsf_Points20kPickedUpLayerInterfaceFactory__pickedUpLayerInterfaceFactoryInterface;
    }
    method process_1($sourceLayerInterface is copy) {
        $!jf_pool.visit_1($sourceLayerInterface);
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory', org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory);

