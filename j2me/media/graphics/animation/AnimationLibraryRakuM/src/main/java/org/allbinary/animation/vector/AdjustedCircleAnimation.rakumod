# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::vector::CircleAnimation;
my $jci_AdjustedCircleAnimation;

class org::allbinary::animation::vector::AdjustedCircleAnimation is org::allbinary::animation::vector::CircleAnimation {
    has $.jf_xAdjustment is rw = 0;
    has $.jf_yAdjustment is rw = 0;

    submethod TWEAK() { $jci_AdjustedCircleAnimation or org::allbinary::animation::vector::AdjustedCircleAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustedCircleAnimation;
        $jci_AdjustedCircleAnimation = True;
        org::allbinary::animation::vector::CircleAnimation.jclinit;
    }

    method initFields_AdjustedCircleAnimation() {
        self;
    }
    method createAnimation_5($width is copy, $height is copy, $xAdjustment is copy, $yAdjustment is copy, $basicColor is copy) {
        $jci_AdjustedCircleAnimation or org::allbinary::animation::vector::AdjustedCircleAnimation.jclinit;
        my $adjustedCircleAnimation = JR.c('org::allbinary::animation::vector::AdjustedCircleAnimation').new.jinit_AdjustedCircleAnimation_3($width, $height, $basicColor);
        $adjustedCircleAnimation.initXY_2($xAdjustment, $yAdjustment);
        return $adjustedCircleAnimation;
    }
    method createW_4($width is copy, $height is copy, $innerWidth is copy, $basicColor is copy) {
        $jci_AdjustedCircleAnimation or org::allbinary::animation::vector::AdjustedCircleAnimation.jclinit;
        my $adjustedCircleAnimation = JR.c('org::allbinary::animation::vector::AdjustedCircleAnimation').new.jinit_AdjustedCircleAnimation_3($width, $height, $basicColor);
        $adjustedCircleAnimation.init_1($innerWidth);
        return $adjustedCircleAnimation;
    }
    method jinit_AdjustedCircleAnimation_3($width is copy, $height is copy, $basicColor is copy) {
        self.jinit_CircleAnimation_3($width, $height, $basicColor);
        self.initFields_AdjustedCircleAnimation();
        self;
    }
    method initXY_2($xAdjustment is copy, $yAdjustment is copy) {
        $!jf_xAdjustment = $xAdjustment;
        $!jf_yAdjustment = $yAdjustment;
    }
    method init_1($innerWidth is copy) {
        if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
            my $widthPortion = (JR.idiv((JR.i32((JR.idiv($innerWidth, 3)) * 10)), 7));
            $!jf_xAdjustment = (-(JR.arith('MINUS', (JR.shr(self.jf_width, 1)), $widthPortion)));
            $!jf_yAdjustment = $!jf_xAdjustment;
        } else {
            $!jf_xAdjustment = (-(JR.arith('MINUS', (JR.shr(self.jf_width, 1)), $innerWidth)));
            $!jf_yAdjustment = $!jf_xAdjustment;
        }
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
        $graphics.drawArc_6(JR.i32($x + $!jf_xAdjustment), JR.i32($y + $!jf_yAdjustment), self.jf_width, self.jf_height, 0, self.jf_TOTAL_ANGLE);
    }
}


JR.register('org::allbinary::animation::vector::AdjustedCircleAnimation', org::allbinary::animation::vector::AdjustedCircleAnimation);

