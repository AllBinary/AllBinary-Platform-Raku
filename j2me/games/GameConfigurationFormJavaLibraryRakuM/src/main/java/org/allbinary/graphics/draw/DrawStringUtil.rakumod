# Generated Code Do Not Modify
# package org.allbinary.graphics.draw
use v6.d;
need JR;
need java::lang::Object;
my $jci_DrawStringUtil;
my $jsf_DrawStringUtil__instance = Any;

class org::allbinary::graphics::draw::DrawStringUtil is java::lang::Object {
    has $.jf_EMPTY_STRING is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_DrawStringUtil or org::allbinary::graphics::draw::DrawStringUtil.jclinit; }

    method jclinit() {
        return if $jci_DrawStringUtil;
        $jci_DrawStringUtil = True;
        $jsf_DrawStringUtil__instance = JR.c('org::allbinary::graphics::draw::DrawStringUtil').new.jinit_DrawStringUtil_0();
    }
    method jsget_instance() is rw { $jci_DrawStringUtil or org::allbinary::graphics::draw::DrawStringUtil.jclinit; $jsf_DrawStringUtil__instance }

    method initFields_DrawStringUtil() {
        $!jf_EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }

    method jinit_DrawStringUtil_0() {
        self.jinit_Object_0();
        self.initFields_DrawStringUtil();
        self;
    }
    method getInstance_0() {
        $jci_DrawStringUtil or org::allbinary::graphics::draw::DrawStringUtil.jclinit;
        return $jsf_DrawStringUtil__instance;
    }
    method drawCenterString_6($graphics is copy, $string is copy, $offset is copy, $length is copy, $x is copy, $y is copy) {
        my $width = (JR.shr($graphics.getFont_0().substringWidth_3($string, $offset, $length), 1));
        {
            $graphics.drawSubstring_6($string, $offset, $length, JR.i32($x - $width), $y, $!jf_anchor);
            CATCH { default {
                my $jcaughtN68667 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68667, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68667;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Exception: stringLength: ').appendint_1($string.length_0()).append_1(' offset: ').appendint_1($offset).append_1(' currentLength: ').appendint_1($length).toString_0(), self, 'drawCenterString');
                } else {
                    JR.throw($jcaughtN68667);
                }
            } }
        }
    }
    method drawCenterStrings_6($graphics is copy, $stringArray is copy, $maxWidth is copy, $charHeight is copy, $x is copy, $y is copy) {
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
                    self.drawCenterString_6($graphics, $string, $offset, $currentLength, $x, JR.i32($y + (JR.i32((JR.i32($index + JR.postInc('INT', $extraLines, 1))) * $charHeight))));
                    $offset = JR.i32($offset + $currentLength);
                    $currentLength = $linePortion;
                }
                JR.inc('INT', $extraLines, -1);
            }
        }
        }
    }
}


JR.register('org::allbinary::graphics::draw::DrawStringUtil', org::allbinary::graphics::draw::DrawStringUtil);

