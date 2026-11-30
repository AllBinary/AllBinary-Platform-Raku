# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_CustomTextBoxIndexedAnimationFactory;

class org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_scaleProperties is rw = Any;
    has $.jf_maxLength is rw = 0;

    submethod TWEAK() { $jci_CustomTextBoxIndexedAnimationFactory or org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomTextBoxIndexedAnimationFactory;
        $jci_CustomTextBoxIndexedAnimationFactory = True;
    }

    method initFields_CustomTextBoxIndexedAnimationFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CustomTextBoxIndexedAnimationFactory_2($fontSize is copy, $maxLength is copy) {
        self.jinit_Object_0();
        self.initFields_CustomTextBoxIndexedAnimationFactory();
        $!jf_scaleProperties = JR.c('org::allbinary::media::ScaleProperties').new.jinit_ScaleProperties_0();
        $!jf_scaleProperties.jf_scaleHeight = $fontSize;
        $!jf_maxLength = $maxLength;
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $abToGBUtil = JR.c('org::allbinary::game::canvas::ABToGBUtil').getInstance_0();
        my $abCanvas = $abToGBUtil.jf_abCanvas;
        my $font = JR.c('javax::microedition::lcdui::Font').getFont_3(JR.c('javax::microedition::lcdui::Font').jsget_FACE_SYSTEM, JR.c('javax::microedition::lcdui::Font').jsget_STYLE_PLAIN, $!jf_scaleProperties.jf_scaleHeight);
        my $customTextBox = JR.c('org::allbinary::animation::text::CustomTextBox2').new.jinit_CustomTextBox2_8($abCanvas.getCustomCommandListener_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_maxLength, JR.c('javax::microedition::lcdui::TextField').jsget_ANY, $font, $abCanvas.getLayerManager_0().getBackgroundBasicColor_0(), $abCanvas.getLayerManager_0().getForegroundBasicColor_0());
        return JR.c('org::allbinary::animation::text::CustomTextBoxIndexedAnimation').new.jinit_CustomTextBoxIndexedAnimation_1($customTextBox);
    }
    method setInitialScale_1($scaleProperties is copy) {
        my $fontSize = $!jf_scaleProperties.jf_scaleHeight;
        $!jf_scaleProperties = $scaleProperties;
        if (($!jf_scaleProperties.jf_scaleHeight < 6)) {
            $!jf_scaleProperties.jf_scaleHeight = $fontSize;
        }
    }
}


JR.register('org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory', org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory);

