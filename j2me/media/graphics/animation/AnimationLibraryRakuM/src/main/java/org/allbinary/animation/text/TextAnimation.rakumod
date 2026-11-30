# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_TextAnimation;

class org::allbinary::animation::text::TextAnimation is org::allbinary::animation::IndexedAnimation does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_textArrayP is rw = Any;
    has $.jf_anchor is rw = 0;
    has $.jf_fontHeight is rw = 0;
    has $.jf_offsetY is rw = 0;
    has $.jf_textChangeListener is rw = Any;

    submethod TWEAK() { $jci_TextAnimation or org::allbinary::animation::text::TextAnimation.jclinit; }

    method jclinit() {
        return if $jci_TextAnimation;
        $jci_TextAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_TextAnimation() {
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_textArrayP = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_ONE_EMPTY_STRING_ARRAY;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        $!jf_fontHeight = 0;
        $!jf_offsetY = 0;
        $!jf_textChangeListener = JR.c('org::allbinary::animation::text::TextChangeListener').getInstance_0();
        self;
    }
    method jinit_TextAnimation_2($text is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_TextAnimation();
        self.setText_1($text);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = $font.getHeight_0();
        my $adjustedFontHeight = JR.d2i((-((JR.d($!jf_fontHeight) * 2.00e0))));
        $!jf_offsetY = (JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor').getInstance_0().isJOGL_0() ?? $adjustedFontHeight !! 0);
        $!jf_textChangeListener.onMeasure_0();
        $!jf_textChangeListener = JR.c('org::allbinary::animation::text::TextChangeListener').getInstance_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        self.paintXYNoUpdate_3($graphics, $x, $y);
    }
    method paintXYNoUpdate_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
        my $size = $!jf_textArrayP.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $graphics.drawString_4($!jf_textArrayP[$index], $x, JR.i32(JR.i32($y + $!jf_offsetY) + (JR.i32($index * $!jf_fontHeight))), $!jf_anchor);
        }
        }
    }
    method setTextWithOnMeasure_2($text is copy, $textChangeListener is copy) {
        self.setText_1($text);
        $!jf_textChangeListener = $textChangeListener;
    }
    method setText_1($text is copy) {
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        if (($text.length_0() > 0)) {
            my $index = 0;
            my $startIndex = 0;
            my $endIndex = 0;
            while (($index >= 0)) {
                $startIndex = $index;
                $index = $text.indexOf_2(10, $startIndex);
                $endIndex = $index;
                if (($index < 0)) {
                    $endIndex = $text.length_0();
                }
                $list.add_1($text.substring_2($startIndex, $endIndex));
                if (($index < 0)) {
                    last;
                }
                JR.inc('INT', $index, 1);
            }
        }
        if (($list.size_0() > 0)) {
            my $textArray = JR.newArray($list.size_0(), Any);
            my $size = $list.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $textArray[$index] = $list.get_1($index);
            }
            }
            $!jf_textArrayP = $textArray;
        } else {
            $!jf_textArrayP = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_ONE_EMPTY_STRING_ARRAY;
        }
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method getTextArray_0() {
        return $!jf_textArrayP;
    }
    method getFontHeight_0() {
        return $!jf_fontHeight;
    }
}


JR.register('org::allbinary::animation::text::TextAnimation', org::allbinary::animation::text::TextAnimation);

