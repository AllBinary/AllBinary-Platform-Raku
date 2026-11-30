# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_CustomTextAnimationFactory;

class org::allbinary::animation::text::CustomTextAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_text is rw = Any;
    has $.jf_initScaleHeight is rw = 0;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_font is rw = Any;
    has $.jf_scaleProperties is rw = Any;

    submethod TWEAK() { $jci_CustomTextAnimationFactory or org::allbinary::animation::text::CustomTextAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomTextAnimationFactory;
        $jci_CustomTextAnimationFactory = True;
    }

    method initFields_CustomTextAnimationFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK;
        $!jf_dx = 0;
        $!jf_dy = 0;
        self;
    }
    method createDXY_5($text is copy, $fontSize is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        $jci_CustomTextAnimationFactory or org::allbinary::animation::text::CustomTextAnimationFactory.jclinit;
        my $customTextAnimationFactory = JR.c('org::allbinary::animation::text::CustomTextAnimationFactory').new.jinit_CustomTextAnimationFactory_3($text, $fontSize, $animationBehaviorFactory);
        $customTextAnimationFactory.jf_dx = $dx;
        $customTextAnimationFactory.jf_dy = $dy;
        return $customTextAnimationFactory;
    }
    method jinit_CustomTextAnimationFactory_3($text is copy, $fontSize is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_CustomTextAnimationFactory();
        $!jf_scaleProperties = JR.c('org::allbinary::media::ScaleProperties').new.jinit_ScaleProperties_0();
        $!jf_text = $text;
        $!jf_scaleProperties.jf_scaleHeight = JR.i32($fontSize - (JR.idiv($fontSize, 4)));
        $!jf_initScaleHeight = $!jf_scaleProperties.jf_scaleHeight;
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        $!jf_font = JR.c('javax::microedition::lcdui::Font').getFont_3(JR.c('javax::microedition::lcdui::Font').jsget_FACE_SYSTEM, JR.c('javax::microedition::lcdui::Font').jsget_STYLE_PLAIN, $!jf_initScaleHeight);
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $customTextAnimation = Any;
        if ((($!jf_dx != 0) || ($!jf_dy != 0))) {
            $customTextAnimation = JR.c('org::allbinary::animation::text::AdjustCustomTextAnimation').new.jinit_AdjustCustomTextAnimation_5($!jf_text, $!jf_scaleProperties.jf_scaleHeight, $!jf_dx, $!jf_dy, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            $customTextAnimation = JR.c('org::allbinary::animation::text::CustomTextAnimation').new.jinit_CustomTextAnimation_3($!jf_text, $!jf_scaleProperties.jf_scaleHeight, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
        $customTextAnimation.setBasicColorP_1($!jf_basicColor);
        return $customTextAnimation;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
    method getWidth_0() {
        return $!jf_font.stringWidth_1($!jf_text);
    }
    method getHeight_0() {
        return $!jf_font.getHeight_0();
    }
}


JR.register('org::allbinary::animation::text::CustomTextAnimationFactory', org::allbinary::animation::text::CustomTextAnimationFactory);

