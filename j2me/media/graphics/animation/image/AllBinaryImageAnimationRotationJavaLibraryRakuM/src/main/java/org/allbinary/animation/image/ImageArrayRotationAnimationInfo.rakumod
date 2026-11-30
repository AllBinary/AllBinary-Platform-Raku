# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageArrayRotationAnimationInfo;

class org::allbinary::animation::image::ImageArrayRotationAnimationInfo is java::lang::Object {
    has $.jf_imageArray is rw = Any;
    has $.jf_angleIncrement is rw = 0;
    has $.jf_totalAngle is rw = 0;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_ImageArrayRotationAnimationInfo or org::allbinary::animation::image::ImageArrayRotationAnimationInfo.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayRotationAnimationInfo;
        $jci_ImageArrayRotationAnimationInfo = True;
    }

    method initFields_ImageArrayRotationAnimationInfo() {
        self;
    }
    method jinit_ImageArrayRotationAnimationInfo_5($imageArray is copy, $angleIncrement is copy, $totalAngle is copy, $dx is copy, $dy is copy) {
        self.jinit_Object_0();
        self.initFields_ImageArrayRotationAnimationInfo();
        $!jf_imageArray = $imageArray;
        $!jf_angleIncrement = $angleIncrement;
        $!jf_totalAngle = $totalAngle;
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        self;
    }
    method setImageArray_1($imageArray is copy) {
        $!jf_imageArray = $imageArray;
    }
    method getImageArray_0() {
        return $!jf_imageArray;
    }
    method getAngleInfoP_0() {
        return JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.i16($!jf_angleIncrement));
    }
    method setTotalAngle_1($totalAngle is copy) {
        $!jf_totalAngle = $totalAngle;
    }
    method getTotalAngle_0() {
        return $!jf_totalAngle;
    }
    method setDx_1($dx is copy) {
        $!jf_dx = $dx;
    }
    method getDx_0() {
        return $!jf_dx;
    }
    method setDy_1($dy is copy) {
        $!jf_dy = $dy;
    }
    method getDy_0() {
        return $!jf_dy;
    }
}


JR.register('org::allbinary::animation::image::ImageArrayRotationAnimationInfo', org::allbinary::animation::image::ImageArrayRotationAnimationInfo);

