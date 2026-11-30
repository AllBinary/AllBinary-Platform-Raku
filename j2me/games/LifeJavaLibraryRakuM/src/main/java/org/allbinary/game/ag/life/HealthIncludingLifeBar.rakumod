# Generated Code Do Not Modify
# package org.allbinary.game.ag.life
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::game::health::HealthListenerInterface;
my $jci_HealthIncludingLifeBar;

class org::allbinary::game::ag::life::HealthIncludingLifeBar is org::allbinary::graphics::paint::Paintable does org::allbinary::game::health::HealthListenerInterface {
    has $.jf_animationInterface is rw = Any;
    has $.jf_life is rw = Any;
    has $.jf_healthInterface is rw = Any;
    has $.jf_allbinaryLayer is rw = Any;

    submethod TWEAK() { $jci_HealthIncludingLifeBar or org::allbinary::game::ag::life::HealthIncludingLifeBar.jclinit; }

    method jclinit() {
        return if $jci_HealthIncludingLifeBar;
        $jci_HealthIncludingLifeBar = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_HealthIncludingLifeBar() {
        self;
    }
    method createHealthIncludingLifeBar_5($layerInterface is copy, $life is copy, $healthInterface is copy, $location is copy, $direction is copy) {
        $jci_HealthIncludingLifeBar or org::allbinary::game::ag::life::HealthIncludingLifeBar.jclinit;
        return JR.c('org::allbinary::game::ag::life::HealthIncludingLifeBar').new.jinit_HealthIncludingLifeBar_5($layerInterface, $life, $healthInterface, JR.c('org::allbinary::game::health::HealthBarTwodAnimation').new.jinit_HealthBarTwodAnimation_2($layerInterface, $location), $direction);
    }
    method jinit_HealthIncludingLifeBar_5($layerInterface is copy, $life is copy, $healthInterface is copy, $animationInterface is copy, $direction is copy) {
        self.jinit_Paintable_0();
        self.initFields_HealthIncludingLifeBar();
        $!jf_allbinaryLayer = $layerInterface;
        $!jf_animationInterface = $animationInterface;
        $!jf_life = $life;
        $!jf_healthInterface = $healthInterface;
        $!jf_healthInterface.addListener_1(self);
        self.onHealthChange_0();
        self;
    }
    method onHealthChange_0() {
        $!jf_animationInterface.onHealthChange_1(JR.idiv((JR.i32((JR.i32($!jf_healthInterface.getHealth_0() + (JR.i32($!jf_healthInterface.getMaxHealth_0() * $!jf_life.get_0())))) * $!jf_allbinaryLayer.getWidth_0())), (JR.i32($!jf_healthInterface.getMaxHealth_0() + (JR.i32($!jf_healthInterface.getMaxHealth_0() * $!jf_life.getStartLives_0()))))));
    }
    method paint_1($graphics is copy) {
        $!jf_animationInterface.paintXY_3($graphics, 0, 0);
    }
    method paintThreed_1($graphics is copy) {
        $!jf_animationInterface.paintThreedXYZ_4($graphics, 0, 0, 0);
    }
}


JR.register('org::allbinary::game::ag::life::HealthIncludingLifeBar', org::allbinary::game::ag::life::HealthIncludingLifeBar);

