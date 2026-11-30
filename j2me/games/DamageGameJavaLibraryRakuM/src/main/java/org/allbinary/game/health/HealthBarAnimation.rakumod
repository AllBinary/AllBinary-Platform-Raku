# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
my $jci_HealthBarAnimation;

class org::allbinary::game::health::HealthBarAnimation is org::allbinary::animation::Animation {
    has $.jf_basicColorFactory is rw = Any;
    has $.jf_x2 is rw = 0;
    has $.jf_thickness is rw = 0;
    has $.jf_location is rw = 0;
    has $.jf_allbinaryLayer is rw = Any;

    submethod TWEAK() { $jci_HealthBarAnimation or org::allbinary::game::health::HealthBarAnimation.jclinit; }

    method jclinit() {
        return if $jci_HealthBarAnimation;
        $jci_HealthBarAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_HealthBarAnimation() {
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        self;
    }
    method jinit_HealthBarAnimation_2($layerInterface is copy, $location is copy) {
        self.jinit_Animation_0();
        self.initFields_HealthBarAnimation();
        $!jf_allbinaryLayer = $layerInterface;
        $!jf_location = $location;
        my $basicHudFactory = JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0();
        if ((($!jf_location != $basicHudFactory.jf_TOPLEFT) && ($!jf_location != $basicHudFactory.jf_BOTTOMLEFT))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Location Not Valid'));
        }
        if (($layerInterface.getWidth_0() > 40)) {
            $!jf_thickness = 3;
        } elsif (($layerInterface.getWidth_0() > 20)) {
            $!jf_thickness = 2;
        } else {
            $!jf_thickness = 1;
        }
        self;
    }
    method onHealthChange_1($newX2 is copy) {
        $!jf_x2 = $newX2;
        my $quarter = (JR.shr($!jf_allbinaryLayer.getWidth_0(), 2));
        if (($!jf_x2 > JR.i32($quarter * 3))) {
            self.jf_basicColor = $!jf_basicColorFactory.jf_GREEN;
            self.jf_colorP = self.jf_basicColor.intValue_0();
        } elsif (($!jf_x2 > JR.i32($quarter * 2))) {
            self.jf_basicColor = $!jf_basicColorFactory.jf_YELLOW;
            self.jf_colorP = self.jf_basicColor.intValue_0();
        } elsif (($!jf_x2 > $quarter)) {
            self.jf_basicColor = $!jf_basicColorFactory.jf_ORANGE;
            self.jf_colorP = self.jf_basicColor.intValue_0();
        } else {
            self.jf_basicColor = $!jf_basicColorFactory.jf_RED;
            self.jf_colorP = self.jf_basicColor.intValue_0();
        }
    }
    method getY_0() {
        my $basicHudFactory = JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0();
        if (($!jf_location == $basicHudFactory.jf_TOPLEFT)) {
            return JR.arith('MINUS', $!jf_allbinaryLayer.getViewPosition_0().getY_0(), 4);
        } elsif (($!jf_location == $basicHudFactory.jf_BOTTOMLEFT)) {
            return JR.i32($!jf_allbinaryLayer.getViewPosition_0().getY2_0() + 4);
        }
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::game::health::HealthBarAnimation', org::allbinary::game::health::HealthBarAnimation);

