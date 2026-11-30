# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::health::HealthBarAnimation;
my $jci_HealthBarTwodAnimation;

class org::allbinary::game::health::HealthBarTwodAnimation is org::allbinary::game::health::HealthBarAnimation {

    submethod TWEAK() { $jci_HealthBarTwodAnimation or org::allbinary::game::health::HealthBarTwodAnimation.jclinit; }

    method jclinit() {
        return if $jci_HealthBarTwodAnimation;
        $jci_HealthBarTwodAnimation = True;
        org::allbinary::game::health::HealthBarAnimation.jclinit;
    }

    method initFields_HealthBarTwodAnimation() {
        self;
    }
    method jinit_HealthBarTwodAnimation_2($layerInterface is copy, $location is copy) {
        self.jinit_HealthBarAnimation_2($layerInterface, $location);
        self.initFields_HealthBarTwodAnimation();
        self;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        my $ax = self.jf_allbinaryLayer.getViewPosition_0().getX_0();
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.jf_basicColor, self.jf_colorP);
        $graphics.fillRect_4($ax, JR.i32(self.getY_0() - 1), self.jf_x2, self.jf_thickness);
    }
}


JR.register('org::allbinary::game::health::HealthBarTwodAnimation', org::allbinary::game::health::HealthBarTwodAnimation);

