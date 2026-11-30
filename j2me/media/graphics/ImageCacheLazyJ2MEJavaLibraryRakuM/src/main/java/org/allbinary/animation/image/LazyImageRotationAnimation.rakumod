# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::RotationAnimation;
need org::allbinary::animation::RotationAnimation;
my $jci_LazyImageRotationAnimation;
my $jsf_LazyImageRotationAnimation__SET_REAL_ANIMATION = 'setRealAnimation';
my $jci_LazyImageRotationAnimation_ActualRotationAnimation;

class org::allbinary::animation::image::LazyImageRotationAnimation is org::allbinary::animation::RotationAnimation {
    has $.jf_logUtil is rw = Any;
    has $.jf_layoutIndex is rw = 0;
    has $.jf_instanceId is rw = 0;
    has $.jf_animationInterfaceFactoryInterface is rw = Any;
    has $.jf_NULL_INDEX_ANIMATION is rw = Any;
    has $.jf_animation is rw = Any;
    has $.jf_scaleProperties is rw = Any;

    submethod TWEAK() { $jci_LazyImageRotationAnimation or org::allbinary::animation::image::LazyImageRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_LazyImageRotationAnimation;
        $jci_LazyImageRotationAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }
    method jsget_SET_REAL_ANIMATION() is rw { $jci_LazyImageRotationAnimation or org::allbinary::animation::image::LazyImageRotationAnimation.jclinit; $jsf_LazyImageRotationAnimation__SET_REAL_ANIMATION }

    method initFields_LazyImageRotationAnimation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_scaleProperties = JR.c('org::allbinary::media::ScaleProperties').jsget_instance;
        self;
    }
    method jinit_LazyImageRotationAnimation_5($layoutIndex is copy, $instanceId is copy, $scaleProperties is copy, $animationInterfaceFactoryInterface is copy, $animationBehavior is copy) {
        self.jinit_RotationAnimation_3(JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_QUARTER_TOTAL_ANGLE), JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(4), $animationBehavior);
        self.initFields_LazyImageRotationAnimation();
        $!jf_layoutIndex = $layoutIndex;
        $!jf_instanceId = $instanceId;
        $!jf_animationInterfaceFactoryInterface = $animationInterfaceFactoryInterface;
        my $imageCache = JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0();
        $imageCache.add_1(self);
        $!jf_scaleProperties = $scaleProperties;
        $!jf_NULL_INDEX_ANIMATION = JR.c('org::allbinary::animation::NullRotationAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        
        $!jf_animation = JR.c('org::allbinary::animation::image::LazyImageRotationAnimation_ActualRotationAnimation').new.jinit_LazyImageRotationAnimation_ActualRotationAnimation_1(self);
        self;
    }
    method setRealAnimation_0() {
        {
            my $animation = $!jf_animation;
            $!jf_animationInterfaceFactoryInterface.setInitialScale_1($!jf_scaleProperties);
            $!jf_animation = $!jf_animationInterfaceFactoryInterface.getInstance_1($!jf_instanceId);
            $!jf_animation.setState_1($animation);
            CATCH { default {
                my $jcaughtN77109 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77109, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77109;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, $jsf_LazyImageRotationAnimation__SET_REAL_ANIMATION, $e);
                } else {
                    JR.throw($jcaughtN77109);
                }
            } }
        }
    }
    method setScale_2($scaleX is copy, $scaleY is copy) {
        $!jf_animation.setScale_2($scaleX, $scaleY);
    }
    method getAnimationBehavior_0() {
        return $!jf_animation.getAnimationBehavior_0();
    }
    method set_1($gl is copy) {
        $!jf_animation.set_1($gl);
    }
    method setAlpha_1($alpha is copy) {
        $!jf_animation.setAlpha_1($alpha);
    }
    method setDx_1($dx is copy) {
        $!jf_animation.setDx_1($dx);
    }
    method setDy_1($dy is copy) {
        $!jf_animation.setDy_1($dy);
    }
    method setMaxScale_2($maxScaleX is copy, $maxScaleY is copy) {
        $!jf_animation.setMaxScale_2($maxScaleX, $maxScaleY);
    }
    method nextRotation_0() {
        my $rotationAnimation = ($!jf_animation);
        $rotationAnimation.nextRotation_0();
    }
    method previousRotation_0() {
        my $rotationAnimation = ($!jf_animation);
        $rotationAnimation.previousRotation_0();
    }
    method nextRotationX_0() {
        my $rotationAnimation = ($!jf_animation);
        $rotationAnimation.nextRotationX_0();
    }
    method previousRotationX_0() {
        my $rotationAnimation = ($!jf_animation);
        $rotationAnimation.previousRotationX_0();
    }
    method nextRotationZ_0() {
        my $rotationAnimation = ($!jf_animation);
        $rotationAnimation.nextRotationZ_0();
    }
    method previousRotationZ_0() {
        my $rotationAnimation = ($!jf_animation);
        $rotationAnimation.previousRotationZ_0();
    }
    method changeBasicColor_1($basicColor is copy) {
        $!jf_animation.changeBasicColor_1($basicColor);
    }
    method getBasicColorP_0() {
        return $!jf_animation.getBasicColorP_0();
    }
    method getChangeBasicColor_0() {
        return $!jf_animation.getChangeBasicColor_0();
    }
    method getChangeColor_0() {
        return $!jf_animation.getChangeColor_0();
    }
    method getColor_0() {
        return $!jf_animation.getColor_0();
    }
    method getDx_0() {
        return $!jf_animation.getDx_0();
    }
    method getDy_0() {
        return $!jf_animation.getDy_0();
    }
    method isThreed_0() {
        return $!jf_animation.isThreed_0();
    }
    method nextFrame_0() {
        $!jf_animation.nextFrame_0();
    }
    method reset_0() {
        $!jf_animation.reset_0();
    }
    method setFrame_1($index is copy) {
        $!jf_animation.setFrame_1($index);
    }
    method getFrame_0() {
        return $!jf_animation.getFrame_0();
    }
    method getAnimationSize_0() {
        return $!jf_animation.getAnimationSize_0();
    }
    method getSize_0() {
        return $!jf_animation.getSize_0();
    }
    method previousFrame_0() {
        $!jf_animation.previousFrame_0();
    }
    method isLastFrame_0() {
        return $!jf_animation.isLastFrame_0();
    }
    method setSequence_1($sequence is copy) {
        $!jf_animation.setSequence_1($sequence);
    }
    method getSequence_0() {
        return $!jf_animation.getSequence_0();
    }
    method getWidth_0() {
        return $!jf_animation.getWidth_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        {
            $!jf_animation.paintXY_3($graphics, $x, $y);
            CATCH { default {
                my $jcaughtN80108 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80108, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80108;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN80108);
                }
            } }
        }
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        {
            $!jf_animation.paintThreedXYZ_4($graphics, $x, $y, $z);
            CATCH { default {
                my $jcaughtN80378 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80378, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80378;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN80378);
                }
            } }
        }
    }
    method toString_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $image = $!jf_animationInterfaceFactoryInterface.getImage_0();
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.org::allbinary::animation::RotationAnimation::toString_0()).append_1($commonSeps.jf_SPACE).append_1($image.getName_0()).append_1($commonSeps.jf_SPACE).appendint_1(JR.d2i($image.getWidth_0())).append_1($commonSeps.jf_SPACE).appendint_1($image.getHeight_0()).toString_0();
    }
}

class org::allbinary::animation::image::LazyImageRotationAnimation_ActualRotationAnimation is org::allbinary::animation::RotationAnimation {
    has $.jf_lazyImageRotationAnimation is rw = Any;
    has $.jf_index is rw = 0;

    submethod TWEAK() { $jci_LazyImageRotationAnimation_ActualRotationAnimation or org::allbinary::animation::image::LazyImageRotationAnimation_ActualRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_LazyImageRotationAnimation_ActualRotationAnimation;
        $jci_LazyImageRotationAnimation_ActualRotationAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }

    method initFields_LazyImageRotationAnimation_ActualRotationAnimation() {
        self;
    }
            method jinit_LazyImageRotationAnimation_ActualRotationAnimation_1($lazyImageRotationAnimation is copy) {
                self.jinit_RotationAnimation_3(JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_QUARTER_TOTAL_ANGLE), JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(4), self.jf_animationBehavior);
                self.initFields_LazyImageRotationAnimation_ActualRotationAnimation();
                $!jf_lazyImageRotationAnimation = $lazyImageRotationAnimation;
                self;
            }
            method setFrame_1($index is copy) {
                $!jf_index = $index;
            }
            method getFrame_0() {
                return $!jf_index;
            }
            method paintXY_3($graphics is copy, $x is copy, $y is copy) {
                {
                    JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0().insertFirst_1(self.jouter);
                    $!jf_lazyImageRotationAnimation.jf_animation = $!jf_lazyImageRotationAnimation.jf_NULL_INDEX_ANIMATION;
                    CATCH { default {
                        my $jcaughtN76160 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN76160, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN76160;
                    my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                    $logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                        } else {
                            JR.throw($jcaughtN76160);
                        }
                    } }
                }
            }
            method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
                {
                    JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0().insertFirst_1(self.jouter);
                    $!jf_lazyImageRotationAnimation.jf_animation = $!jf_lazyImageRotationAnimation.jf_NULL_INDEX_ANIMATION;
                    CATCH { default {
                        my $jcaughtN76513 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN76513, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN76513;
                    my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                    $logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                        } else {
                            JR.throw($jcaughtN76513);
                        }
                    } }
                }
            }
}


JR.register('org::allbinary::animation::image::LazyImageRotationAnimation', org::allbinary::animation::image::LazyImageRotationAnimation);
JR.register('org::allbinary::animation::image::LazyImageRotationAnimation_ActualRotationAnimation', org::allbinary::animation::image::LazyImageRotationAnimation_ActualRotationAnimation);

