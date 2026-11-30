# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageBaseRotationAnimation;
my $jci_AllBinaryNoFlickerAndroidImageRotationAnimation;

class org::allbinary::animation::image::AllBinaryNoFlickerAndroidImageRotationAnimation is org::allbinary::animation::image::ImageBaseRotationAnimation {
    has $.jf_imageModifierUtil is rw = Any;
    has $.jf_androidImageUtil is rw = Any;
    has $.jf_matrix is rw = Any;
    has $.jf_halfWidth is rw = 0;
    has $.jf_halfHeight is rw = 0;
    has $.jf_increment is rw = 0;
    has $.jf_originalImage is rw = Any;
    has $.jf_twoImages is rw = Any;
    has $.jf_imageToShow is rw = Any;
    has $.jf_bufferedImageIndex is rw = 0;

    submethod TWEAK() { $jci_AllBinaryNoFlickerAndroidImageRotationAnimation or org::allbinary::animation::image::AllBinaryNoFlickerAndroidImageRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryNoFlickerAndroidImageRotationAnimation;
        $jci_AllBinaryNoFlickerAndroidImageRotationAnimation = True;
        org::allbinary::animation::image::ImageBaseRotationAnimation.jclinit;
    }

    method initFields_AllBinaryNoFlickerAndroidImageRotationAnimation() {
        $!jf_imageModifierUtil = JR.c('org::allbinary::media::image::ImageModifierUtil').getInstanceOrCreate_0();
        $!jf_androidImageUtil = JR.c('org::allbinary::media::image::AndroidImageUtil').getInstance_0();
        $!jf_matrix = JR.c('android::graphics::Matrix').new.jinit_Matrix_0();
        $!jf_twoImages = JR.newArray(2, Any);
        self;
    }
    method jinit_AllBinaryNoFlickerAndroidImageRotationAnimation_5($originalImage is copy, $image is copy, $angleInfo is copy, $totalAngle is copy, $animationBehavior is copy) {
        self.jinit_ImageBaseRotationAnimation_4($image, $angleInfo, $totalAngle, $animationBehavior);
        self.initFields_AllBinaryNoFlickerAndroidImageRotationAnimation();
        $!jf_originalImage = $originalImage;
        $!jf_halfWidth = (JR.shr($image.getWidth_0(), 1));
        $!jf_halfHeight = (JR.shr($image.getHeight_0(), 1));
        $!jf_increment = (self.jf_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0());
        $!jf_imageToShow = $image;
        $!jf_twoImages[0] = $image;
        $!jf_twoImages[1] = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0().createImage_1($image);
        self;
    }
    method setBasicColorP_1($basicColor is copy) {
        my $changed = False;
        if (((!(self.getBasicColorP_0()).defined) || (self.getBasicColorP_0().intValue_0() != $basicColor.intValue_0()))) {
            $!jf_imageModifierUtil.setColor_4($!jf_originalImage, $!jf_imageToShow, 0, $basicColor);
            $changed = True;
        }
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::setBasicColorP_1($basicColor);
        if ($changed) {
            $!jf_matrix.setRotate_3(JR.f32(0.0e0), JR.f32($!jf_halfWidth), JR.f32($!jf_halfHeight));
            self.updateImage_0();
        }
    }
    method changeBasicColor_1($basicColor is copy) {
        self.setBasicColorP_1($basicColor);
    }
    method setAlpha_1($alpha is copy) {
        my $changed = False;
        if ((!JR.same(self.jf_alphaP, $alpha))) {
            $changed = True;
        }
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::setAlpha_1($alpha);
        $!jf_imageModifierUtil.setAlpha_4($!jf_originalImage, $!jf_imageToShow, 0, self.jf_alphaP);
        if ($changed) {
            $!jf_matrix.setRotate_3(JR.f32(0.0e0), JR.f32($!jf_halfWidth), JR.f32($!jf_halfHeight));
            self.updateImage_0();
        }
    }
    method nextRotation_0() {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::nextRotation_0();
        $!jf_matrix.setRotate_3(JR.f32($!jf_increment), JR.f32($!jf_halfWidth), JR.f32($!jf_halfHeight));
        self.updateImage_0();
    }
    method previousRotation_0() {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::previousRotation_0();
        $!jf_matrix.setRotate_3(JR.f32((-$!jf_increment)), JR.f32($!jf_halfWidth), JR.f32($!jf_halfHeight));
        self.updateImage_0();
    }
    method updateImage_0() {
        $!jf_androidImageUtil.rotate_4($!jf_twoImages[$!jf_bufferedImageIndex], $!jf_originalImage, $!jf_matrix, $!jf_imageModifierUtil.jf_paint);
        self.swap_0();
    }
    method setFrame_1($index is copy) {
        my $currentFrame = self.jf_circularIndexUtil.getIndex_0();
        self.jf_circularIndexUtil.setIndex_1($index);
        my $newFrame = self.jf_circularIndexUtil.getIndex_0();
        self.jf_angleInfo.adjustAngle_1($newFrame);
        $!jf_matrix.setRotate_3(JR.f32(JR.f32((JR.i32($newFrame - $currentFrame))) * JR.f32($!jf_increment)), JR.f32($!jf_halfWidth), JR.f32($!jf_halfHeight));
        self.updateImage_0();
    }
    method swap_0() {
        $!jf_imageToShow = $!jf_twoImages[$!jf_bufferedImageIndex];
        if (($!jf_bufferedImageIndex == 0)) {
            $!jf_bufferedImageIndex = 1;
        } else {
            $!jf_bufferedImageIndex = 0;
        }
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawImage_4($!jf_imageToShow, $x, $y, self.jf_anchor);
    }
}


JR.register('org::allbinary::animation::image::AllBinaryNoFlickerAndroidImageRotationAnimation', org::allbinary::animation::image::AllBinaryNoFlickerAndroidImageRotationAnimation);

