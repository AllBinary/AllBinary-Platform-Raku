# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_HealthBarAnimationInterfaceFactory;

class org::allbinary::game::health::HealthBarAnimationInterfaceFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {

    submethod TWEAK() { $jci_HealthBarAnimationInterfaceFactory or org::allbinary::game::health::HealthBarAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_HealthBarAnimationInterfaceFactory;
        $jci_HealthBarAnimationInterfaceFactory = True;
    }

    method initFields_HealthBarAnimationInterfaceFactory() {
        self;
    }
    method jinit_HealthBarAnimationInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_HealthBarAnimationInterfaceFactory();
        self;
    }
    method getInstanceByLocation_2($layerInterface is copy, $location is copy) {
        return JR.c('org::allbinary::game::health::HealthBarThreedAnimation').new.jinit_HealthBarThreedAnimation_2($layerInterface, $location);
    }
    method getInstance_1($instanceId is copy) {
        return Any;
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        return Any;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::game::health::HealthBarAnimationInterfaceFactory', org::allbinary::game::health::HealthBarAnimationInterfaceFactory);

