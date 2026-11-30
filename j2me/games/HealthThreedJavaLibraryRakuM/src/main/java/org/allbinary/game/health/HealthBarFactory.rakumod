# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
my $jci_HealthBarFactory;

class org::allbinary::game::health::HealthBarFactory is java::lang::Object {

    submethod TWEAK() { $jci_HealthBarFactory or org::allbinary::game::health::HealthBarFactory.jclinit; }

    method jclinit() {
        return if $jci_HealthBarFactory;
        $jci_HealthBarFactory = True;
    }

    method initFields_HealthBarFactory() {
        self;
    }

    method jinit_HealthBarFactory_0() {
        self.jinit_Object_0();
        self.initFields_HealthBarFactory();
        self;
    }
    method getInstance_4($layerInterface is copy, $healthInterface is copy, $location is copy, $direction is copy) {
        if (JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').getInstance_0().isAnyThreed_0()) {
            my $featuredAnimationInterfaceFactoryInterfaceFactory = JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0();
            my $healthBarAnimationInterfaceFactory = $featuredAnimationInterfaceFactoryInterfaceFactory.get_1(JR.c('org::allbinary::game::health::Health').jsget_NAME);
            return JR.c('org::allbinary::game::health::HealthBar').new.jinit_HealthBar_4($layerInterface, $healthInterface, $healthBarAnimationInterfaceFactory.getInstanceByLocation_2($layerInterface, $location), $direction);
        } else {
            return JR.c('org::allbinary::game::health::HealthBar').new.jinit_HealthBar_4($layerInterface, $healthInterface, JR.c('org::allbinary::game::health::HealthBarTwodAnimation').new.jinit_HealthBarTwodAnimation_2($layerInterface, $location), $direction);
        }
    }
}


JR.register('org::allbinary::game::health::HealthBarFactory', org::allbinary::game::health::HealthBarFactory);

