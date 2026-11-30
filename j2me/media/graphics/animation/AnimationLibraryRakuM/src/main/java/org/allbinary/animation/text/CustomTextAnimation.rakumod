# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::text::TextAnimation;
need org::allbinary::animation::text::TextInterface;
my $jci_CustomTextAnimation;

class org::allbinary::animation::text::CustomTextAnimation is org::allbinary::animation::text::TextAnimation does org::allbinary::animation::text::TextInterface {
    has $.jf_fontDebugFactory is rw = Any;
    has $.jf_fontSize is rw = 0;
    has $.jf_font is rw = Any;
    has $.jf_lastText is rw = Any;
    has $.jf_hasChanged is rw = False;
    has $.jf_textWidth is rw = 0;

    submethod TWEAK() { $jci_CustomTextAnimation or org::allbinary::animation::text::CustomTextAnimation.jclinit; }

    method jclinit() {
        return if $jci_CustomTextAnimation;
        $jci_CustomTextAnimation = True;
        org::allbinary::animation::text::TextAnimation.jclinit;
    }

    method initFields_CustomTextAnimation() {
        $!jf_fontDebugFactory = JR.c('org::allbinary::graphics::font::FontDebugFactory').getInstance_0();
        $!jf_lastText = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_INIT_STRING;
        $!jf_hasChanged = True;
        self;
    }
    method jinit_CustomTextAnimation_3($text is copy, $fontSize is copy, $animationBehavior is copy) {
        self.jinit_TextAnimation_2($text, $animationBehavior);
        self.initFields_CustomTextAnimation();
        $!jf_fontSize = $fontSize;
        $!jf_font = JR.c('javax::microedition::lcdui::Font').getFont_3(JR.c('javax::microedition::lcdui::Font').jsget_FACE_SYSTEM, JR.c('javax::microedition::lcdui::Font').jsget_STYLE_PLAIN, $fontSize);
        self;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        my $existingFont = $graphics.getFont_0();
        $!jf_fontDebugFactory.setFont_2($!jf_font, $graphics);
        self.org::allbinary::animation::text::TextAnimation::paintXYNoUpdate_3($graphics, $x, $y);
        $!jf_fontDebugFactory.setFont_2($existingFont, $graphics);
    }
    method setScale_2($scaleX is copy, $scaleY is copy) {
        if (($scaleX != $scaleY)) {
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
        }
        $!jf_hasChanged = True;
        $!jf_font = JR.c('javax::microedition::lcdui::Font').getFont_3(JR.c('javax::microedition::lcdui::Font').jsget_FACE_SYSTEM, JR.c('javax::microedition::lcdui::Font').jsget_STYLE_PLAIN, JR.d2i((JR.f32(JR.f32($!jf_fontSize) * $scaleX))));
    }
    method setTextWithOnMeasure_2($text is copy, $textChangeListener is copy) {
        self.org::allbinary::animation::text::TextAnimation::setTextWithOnMeasure_2($text, $textChangeListener);
    }
    method setText_1($text is copy) {
        if ((!JR.same($!jf_lastText, $text))) {
            $!jf_hasChanged = True;
            $!jf_lastText = $text;
            self.org::allbinary::animation::text::TextAnimation::setText_1($text);
        }
    }
    method getText_0() {
        return $!jf_lastText;
    }
    method getWidth_0() {
        if ($!jf_hasChanged) {
            $!jf_textWidth = $!jf_font.stringWidth_1(self.jf_textArrayP[0]);
            $!jf_hasChanged = False;
        }
        return $!jf_textWidth;
    }
    method getFontHeight_0() {
        return $!jf_font.getHeight_0();
    }
}


JR.register('org::allbinary::animation::text::CustomTextAnimation', org::allbinary::animation::text::CustomTextAnimation);

