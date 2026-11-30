# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
need org::allbinary::game::input::event::RawKeyEventListener;
need org::allbinary::graphics::font::UpdateMyFontInterface;
need org::allbinary::animation::text::TextInterface;
my $jci_CustomTextBoxIndexedAnimation;

class org::allbinary::animation::text::CustomTextBoxIndexedAnimation is org::allbinary::animation::IndexedAnimation does org::allbinary::game::input::event::RawKeyEventListener does org::allbinary::graphics::font::UpdateMyFontInterface does org::allbinary::animation::text::TextInterface {
    has $.jf_customTextBox is rw = Any;
    has $.jf_lastText is rw = Any;
    has $.jf_hasChanged is rw = False;
    has $.jf_textChangeListener is rw = Any;

    submethod TWEAK() { $jci_CustomTextBoxIndexedAnimation or org::allbinary::animation::text::CustomTextBoxIndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_CustomTextBoxIndexedAnimation;
        $jci_CustomTextBoxIndexedAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_CustomTextBoxIndexedAnimation() {
        $!jf_lastText = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_INIT_STRING;
        $!jf_hasChanged = True;
        $!jf_textChangeListener = JR.c('org::allbinary::animation::text::TextChangeListener').getInstance_0();
        self;
    }
    method jinit_CustomTextBoxIndexedAnimation_1($customTextBox is copy) {
        self.jinit_IndexedAnimation_1(JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
        self.initFields_CustomTextBoxIndexedAnimation();
        $!jf_customTextBox = $customTextBox;
        self;
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_customTextBox.getTextFieldItem_0().setForegroundBasicColorP_1($basicColor);
    }
    method setBackgroundBasicColorP_1($basicColor is copy) {
        $!jf_customTextBox.getTextFieldItem_0().setBackgroundBasicColorP_1($basicColor);
    }
    method setTextWithOnMeasure_2($text is copy, $textChangeListener is copy) {
        self.setText_1($text);
        $!jf_textChangeListener = $textChangeListener;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_textChangeListener.onMeasure_0();
        $!jf_textChangeListener = JR.c('org::allbinary::animation::text::TextChangeListener').getInstance_0();
    }
    method setText_1($text is copy) {
        if ((!JR.same($!jf_lastText, $text))) {
            $!jf_hasChanged = True;
            $!jf_lastText = $text;
            $!jf_customTextBox.getTextFieldItem_0().setString_1($text);
        }
    }
    method getText_0() {
        return $!jf_customTextBox.getTextFieldItem_0().getString_0();
    }
    method onEventRaw_3($keyCode is copy, $deviceId is copy, $repeated is copy) {
        $!jf_customTextBox.onEventRaw_3($keyCode, $deviceId, $repeated);
    }
    method getFontHeight_0() {
        return $!jf_customTextBox.getTextFieldItem_0().getFontHeight_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_customTextBox.paintXY_3($graphics, $x, $y);
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
    }
    method getWidth_0() {
        return self.org::allbinary::animation::IndexedAnimation::getWidth_0();
    }
}


JR.register('org::allbinary::animation::text::CustomTextBoxIndexedAnimation', org::allbinary::animation::text::CustomTextBoxIndexedAnimation);

