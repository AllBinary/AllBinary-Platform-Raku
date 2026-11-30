# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterface;
need org::allbinary::image::opengles::OpenGLSurfaceChangedInterface;
my $jci_Animation;

class org::allbinary::animation::Animation is java::lang::Object does org::allbinary::animation::AnimationInterface does org::allbinary::image::opengles::OpenGLSurfaceChangedInterface {
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_colorP is rw = 0;
    has $.jf_changeBasicColorP is rw = Any;
    has $.jf_changeColorP is rw = 0;
    has $.jf_alphaP is rw = 0;

    submethod TWEAK() { $jci_Animation or org::allbinary::animation::Animation.jclinit; }

    method jclinit() {
        return if $jci_Animation;
        $jci_Animation = True;
    }

    method initFields_Animation() {
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        $!jf_changeBasicColorP = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_NULL_COLOR;
        self;
    }
    method jinit_Animation_0() {
        self.jinit_Object_0();
        self.initFields_Animation();
        self;
    }
    method setAlpha_1($alpha is copy) {
        $!jf_alphaP = $alpha;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
    }
    method isThreed_0() {
        return False;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
        $!jf_colorP = $!jf_basicColor.intValue_0();
    }
    method setBackgroundBasicColorP_1($basicColor is copy) {
    }
    method getChangeBasicColor_0() {
        return $!jf_changeBasicColorP;
    }
    method changeBasicColor_1($basicColor is copy) {
        $!jf_changeBasicColorP = $basicColor;
        $!jf_changeColorP = $!jf_changeBasicColorP.intValue_0();
    }
    method getChangeColor_0() {
        return $!jf_changeColorP;
    }
    method getColor_0() {
        return $!jf_colorP;
    }
    method setScale_2($scaleX is copy, $scaleY is copy) {
    }
    method setMaxScale_2($maxScaleX is copy, $maxScaleY is copy) {
    }
    method set_1($gl is copy) {
    }
    method setDx_1($dx is copy) {
    }
    method getDx_0() {
        return 0;
    }
    method setDy_1($dy is copy) {
    }
    method getDy_0() {
        return 0;
    }
}


JR.register('org::allbinary::animation::Animation', org::allbinary::animation::Animation);

