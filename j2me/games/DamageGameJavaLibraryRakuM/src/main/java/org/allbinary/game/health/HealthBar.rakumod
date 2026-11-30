# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::game::health::HealthListenerInterface;
my $jci_HealthBar;

class org::allbinary::game::health::HealthBar is org::allbinary::graphics::paint::Paintable does org::allbinary::game::health::HealthListenerInterface {
    has $.jf_animationInterface is rw = Any;
    has $.jf_healthInterface is rw = Any;
    has $.jf_allbinaryLayer is rw = Any;

    submethod TWEAK() { $jci_HealthBar or org::allbinary::game::health::HealthBar.jclinit; }

    method jclinit() {
        return if $jci_HealthBar;
        $jci_HealthBar = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_HealthBar() {
        self;
    }
    method jinit_HealthBar_4($layerInterface is copy, $healthInterface is copy, $animationInterface is copy, $direction is copy) {
        self.jinit_Paintable_0();
        self.initFields_HealthBar();
        $!jf_allbinaryLayer = $layerInterface;
        $!jf_animationInterface = $animationInterface;
        $!jf_healthInterface = $healthInterface;
        $!jf_healthInterface.addListener_1(self);
        self.onHealthChange_0();
        self;
    }
    method onHealthChange_0() {
        $!jf_animationInterface.onHealthChange_1(JR.idiv(JR.i32($!jf_healthInterface.getHealth_0() * $!jf_allbinaryLayer.getWidth_0()), $!jf_healthInterface.getMaxHealth_0()));
    }
    method paint_1($graphics is copy) {
        $!jf_animationInterface.paintXY_3($graphics, 0, 0);
    }
    method paintThreed_1($graphics is copy) {
        $!jf_animationInterface.paintThreedXYZ_4($graphics, 0, 0, 0);
    }
}


JR.register('org::allbinary::game::health::HealthBar', org::allbinary::game::health::HealthBar);

