# Generated Code Do Not Modify
# package org.allbinary.graphics.draw
use v6.d;
need JR;
need java::lang::Object;
my $jci_DrawVerticalStringUtil;
my $jsf_DrawVerticalStringUtil__instance = Any;

class org::allbinary::graphics::draw::DrawVerticalStringUtil is java::lang::Object {
    has $.jf_EMPTY_STRING is rw = Any;
    has $.jf_anchor is rw = 0;
    has $.jf_charHeight is rw = 0;
    has $.jf_offsetY is rw = 0;
    has $.jf_offsetXArray is rw = Any;

    submethod TWEAK() { $jci_DrawVerticalStringUtil or org::allbinary::graphics::draw::DrawVerticalStringUtil.jclinit; }

    method jclinit() {
        return if $jci_DrawVerticalStringUtil;
        $jci_DrawVerticalStringUtil = True;
        $jsf_DrawVerticalStringUtil__instance = JR.c('org::allbinary::graphics::draw::DrawVerticalStringUtil').new.jinit_DrawVerticalStringUtil_0();
    }
    method jsget_instance() is rw { $jci_DrawVerticalStringUtil or org::allbinary::graphics::draw::DrawVerticalStringUtil.jclinit; $jsf_DrawVerticalStringUtil__instance }

    method initFields_DrawVerticalStringUtil() {
        $!jf_EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        $!jf_offsetXArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
        self;
    }

    method jinit_DrawVerticalStringUtil_0() {
        self.jinit_Object_0();
        self.initFields_DrawVerticalStringUtil();
        self;
    }
    method getInstance_0() {
        $jci_DrawVerticalStringUtil or org::allbinary::graphics::draw::DrawVerticalStringUtil.jclinit;
        return $jsf_DrawVerticalStringUtil__instance;
    }
    method updateMeasurement_2($graphics is copy, $string is copy) {
        my $openGLFeatureUtil = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').getInstance_0();
        my $font = $graphics.getFont_0();
        $!jf_charHeight = $font.getHeight_0();
        $!jf_offsetY = 0;
        if (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
            $!jf_charHeight = JR.i32($!jf_charHeight + 1);
        } elsif ($openGLFeatureUtil.isAnyThreed_0()) {
            $!jf_charHeight = JR.i32($!jf_charHeight + 2);
            if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
            } else {
                $!jf_offsetY = JR.i32(2 + (JR.idiv(JR.i32($!jf_charHeight * 2), 3)));
            }
        }
        my $size = $string.length_0();
        my $aChar = 0;
        my $offsetXArray = JR.newArray($size, 0);
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $aChar = $string.charAt_1($index);
            if ($openGLFeatureUtil.isAnyThreed_0()) {
                $offsetXArray[$index] = JR.idiv($font.charWidth_1($aChar), 2);
            }
        }
        }
        $!jf_offsetXArray = $offsetXArray;
    }
    method paintVerticle_5($graphics is copy, $string is copy, $x is copy, $y is copy, $anchor is copy) {
        my $size = $string.length_0();
        my $aChar = 0;
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $aChar = $string.charAt_1($index);
            $graphics.drawChar_4($aChar, JR.i32($x + $!jf_offsetXArray[$index]), JR.i32(JR.i32($y + (JR.i32($!jf_charHeight * $index))) + $!jf_offsetY), $anchor);
        }
        }
    }
    method drawCenterString_6($graphics is copy, $string is copy, $offset is copy, $length is copy, $x is copy, $y is copy) {
        my $width = (JR.shr($graphics.getFont_0().substringWidth_3($string, $offset, $length), 1));
        {
            $graphics.drawSubstring_6($string, $offset, $length, JR.i32($x - $width), $y, $!jf_anchor);
            CATCH { default {
                my $jcaughtN70062 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70062, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70062;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Exception: stringLength: ').appendint_1($string.length_0()).append_1(' offset: ').appendint_1($offset).append_1(' currentLength: ').appendint_1($length).toString_0(), self, 'drawCenterString');
                } else {
                    JR.throw($jcaughtN70062);
                }
            } }
        }
    }
    method drawCenterStrings_5($graphics is copy, $stringArray is copy, $maxWidth is copy, $x is copy, $y is copy) {
        my $extraLines = 0;
        {
            my $index = 0;
            loop (; ($index < $stringArray.elems); JR.inc('INT', $index, 1)) {
            my $string = $stringArray[$index];
            if ((!JR.same($string, $!jf_EMPTY_STRING))) {
                my $width = $graphics.getFont_0().stringWidth_1($string);
                my $minTotalLines = 1;
                if (($width > $maxWidth)) {
                    $minTotalLines = JR.i32((JR.idiv($width, $maxWidth)) + 1);
                }
                my $linePortion = JR.idiv($string.length_0(), $minTotalLines);
                my $offset = 0;
                my $currentLength = $linePortion;
                my $size = $string.length_0();
                while (($offset < $size)) {
                    if ((JR.i32($offset + $currentLength) > $size)) {
                        $currentLength = JR.i32($size - $offset);
                    }
                    if ((JR.i32($offset + $currentLength) != $size)) {
                        while ((($currentLength > 0) && ($stringArray[$index].charAt_1(JR.i32($offset + $currentLength)) != 32))) {
                            JR.inc('INT', $currentLength, -1);
                        }
                        if (($currentLength <= 4)) {
                            $currentLength = $linePortion;
                        }
                    }
                    self.drawCenterString_6($graphics, $string, $offset, $currentLength, $x, JR.i32($y + (JR.i32((JR.i32($index + JR.postInc('INT', $extraLines, 1))) * $!jf_charHeight))));
                    $offset = JR.i32($offset + $currentLength);
                    $currentLength = $linePortion;
                }
                JR.inc('INT', $extraLines, -1);
            }
        }
        }
    }
}


JR.register('org::allbinary::graphics::draw::DrawVerticalStringUtil', org::allbinary::graphics::draw::DrawVerticalStringUtil);

