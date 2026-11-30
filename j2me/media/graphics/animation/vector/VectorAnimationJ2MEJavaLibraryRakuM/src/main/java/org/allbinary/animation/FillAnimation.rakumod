# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
my $jci_FillAnimation;

class org::allbinary::animation::FillAnimation is org::allbinary::animation::IndexedAnimation {
    has $.jf_pixelBuffer is rw = Any;
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_FillAnimation or org::allbinary::animation::FillAnimation.jclinit; }

    method jclinit() {
        return if $jci_FillAnimation;
        $jci_FillAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_FillAnimation() {
        self;
    }
    method jinit_FillAnimation_4($pixelBuffer is copy, $width is copy, $height is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_FillAnimation();
        $!jf_width = 100;
        $!jf_height = 100;
        $!jf_pixelBuffer = $pixelBuffer;
        self;
    }
    method setBasicColorP_1($basicColor is copy) {
        my $changed = False;
        if (((!(self.getBasicColorP_0()).defined) || (self.getBasicColorP_0().intValue_0() != $basicColor.intValue_0()))) {
            $changed = True;
        }
        self.org::allbinary::animation::IndexedAnimation::setBasicColorP_1($basicColor);
        if ($changed) {
            self.updateModifiers_0();
        }
    }
    method changeBasicColor_1($basicColor is copy) {
        my $changed = False;
        if (((!(self.getChangeBasicColor_0()).defined) || (self.getChangeBasicColor_0().intValue_0() != $basicColor.intValue_0()))) {
            $changed = True;
        }
        self.org::allbinary::animation::IndexedAnimation::changeBasicColor_1($basicColor);
        if ($changed) {
            self.updateModifiers_0();
        }
    }
    method setAlpha_1($alpha is copy) {
        my $changed = False;
        if ((!JR.same(self.jf_alphaP, $alpha))) {
            $changed = True;
        }
        self.org::allbinary::animation::IndexedAnimation::setAlpha_1($alpha);
        if ($changed) {
            self.updateModifiers_0();
        }
    }
    method setScale_2($scaleX is copy, $scaleY is copy) {
    }
    method setMaxScale_2($maxScaleX is copy, $maxScaleY is copy) {
    }
    method updateModifiers_0() {
    }
    method paint_1($g is copy) {
        $g.drawRGB_8($!jf_pixelBuffer, 0, $!jf_width, 0, 0, $!jf_width, $!jf_height, True);
    }
}


JR.register('org::allbinary::animation::FillAnimation', org::allbinary::animation::FillAnimation);

