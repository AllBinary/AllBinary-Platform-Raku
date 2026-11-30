# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_SpriteSplitterUtil;
my $jsf_SpriteSplitterUtil__instance = Any;

class org::allbinary::media::image::SpriteSplitterUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_ANIMATIONS_LABELS is rw = Any;
    has $.jf_DIRECTIONAL_ANIMATIONS is rw = Any;
    has $.jf_HORIZONTAL_ANIMATIONS is rw = Any;
    has $.jf_HORIZONTAL_SPRITE is rw = Any;
    has $.jf_ROW_NAME is rw = Any;
    has $.jf__ROW is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterUtil or org::allbinary::media::image::SpriteSplitterUtil.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterUtil;
        $jci_SpriteSplitterUtil = True;
        $jsf_SpriteSplitterUtil__instance = JR.c('org::allbinary::media::image::SpriteSplitterUtil').new.jinit_SpriteSplitterUtil_0();
    }
    method jsget_instance() is rw { $jci_SpriteSplitterUtil or org::allbinary::media::image::SpriteSplitterUtil.jclinit; $jsf_SpriteSplitterUtil__instance }

    method initFields_SpriteSplitterUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_ANIMATIONS_LABELS = ['Row Total:', 'Column Total:', 'Column Total:', 'Row Total:', 'Column Total:', 'Row Total:',];
        $!jf_DIRECTIONAL_ANIMATIONS = 'Directional DLRU';
        $!jf_HORIZONTAL_ANIMATIONS = 'Horizontal Animations';
        $!jf_HORIZONTAL_SPRITE = 'Horizontal A=R=Y F=C=X';
        $!jf_ROW_NAME = ['idle', 'walk', 'attack', 'defeat',];
        $!jf__ROW = '_row';
        self;
    }

    method jinit_SpriteSplitterUtil_0() {
        self.jinit_Object_0();
        self.initFields_SpriteSplitterUtil();
        self;
    }
    method getInstance_0() {
        $jci_SpriteSplitterUtil or org::allbinary::media::image::SpriteSplitterUtil.jclinit;
        return $jsf_SpriteSplitterUtil__instance;
    }
    method process_9($imageProcessorInput is copy, $totalFrames is copy, $totalAnimations is copy, $widthReduction is copy, $heightReduction is copy, $increaseWidth is copy, $increaseHeight is copy, $spriteType is copy, $visitor is copy) {
        my $bufferedImage = Any;
        my $generatedBufferedImageArray = Any;
        my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
        {
            my $index = 0;
            loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
            $bufferedImage = $bufferedImageArray[$index];
            $!jf_logUtil.putF_3($spriteType, self, $!jf_commonStrings.jf_RUN);
            if ((JR.same($spriteType, $!jf_HORIZONTAL_SPRITE))) {
                my $cellHeight = JR.div($bufferedImage.getHeight_0(), $totalAnimations);
                my $cellWidth = JR.div($bufferedImage.getWidth_0(), $totalFrames);
                my $columns = $totalFrames;
                my $rows = $totalAnimations;
                $generatedBufferedImageArray = JR.newArray2($rows, $columns, Any);
                $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Processing Individual Cells columns: ') ~ JR.str($columns))) ~ JR.s(' rows: '))) ~ JR.str($rows)), self, $!jf_commonStrings.jf_RUN);
                $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Processing Individual Cells cellHeight: ') ~ JR.str($cellHeight))) ~ JR.s(' cellWidth: '))) ~ JR.str($cellWidth)), self, $!jf_commonStrings.jf_RUN);
                my $imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
                my $nameEnding = Any;
                my $x = 0;
                my $y = 0;
                {
                    my $index2 = 0;
                    loop (; ($index2 < $rows); JR.inc('INT', $index2, 1)) {
                    $y = JR.i32($cellHeight * $index2);
                    {
                        my $index3 = 0;
                        loop (; ($index3 < $columns); JR.inc('INT', $index3, 1)) {
                        $x = JR.i32($cellWidth * $index3);
                        $generatedBufferedImageArray[$index2][$index3] = $bufferedImage.getSubimage_4(JR.i32($x + $widthReduction), JR.i32($y + $heightReduction), JR.i32($cellWidth - (JR.i32($widthReduction * 2))), JR.i32($cellHeight - (JR.i32($heightReduction * 2))));
                        if ((($increaseWidth != 0) || ($increaseHeight != 0))) {
                            $generatedBufferedImageArray[$index2][$index3] = $imageUtil.createBufferedImageAllowTranslate_5($generatedBufferedImageArray[$index2][$index3], JR.i32($cellWidth + $increaseWidth), JR.i32($cellHeight + $increaseHeight), False, True);
                        }
                        $nameEnding = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().appendint_1($index2).append_1($!jf_commonSeps.jf_UNDERSCORE).appendint_1($index3).toString_0();
                        $visitor.visit_3($generatedBufferedImageArray[$index2][$index3], $nameEnding, $index);
                    }
                    }
                }
                }
                $!jf_logUtil.putF_3('Processing Rows from Cells', self, $!jf_commonStrings.jf_RUN);
                my $imageUnifierProperties = JR.c('org::allbinary::media::image::ImageUnifierProperties').new.jinit_ImageUnifierProperties_0();
                $imageUnifierProperties.setRows_1(JR.c('java::lang::Integer').valueOf_1(1));
                $imageUnifierProperties.setColumns_1(JR.c('java::lang::Integer').valueOf_1($columns));
                my $imageUnifierCell = JR.c('org::allbinary::media::image::ImageUnifierCell').new.jinit_ImageUnifierCell_2(JR.c('java::lang::Integer').valueOf_1(JR.i32($cellWidth - (JR.i32(2 * $widthReduction)))), JR.c('java::lang::Integer').valueOf_1(JR.i32($cellHeight - (JR.i32(2 * $heightReduction)))));
                $imageUnifierProperties.setImageUnifierCell_1($imageUnifierCell);
                {
                    my $index2 = 0;
                    loop (; ($index2 < $rows); JR.inc('INT', $index2, 1)) {
                    $y = JR.i32($cellHeight * $index2);
                    my $tempBufferedImageArray = JR.newArray($columns, Any);
                    {
                        my $index3 = 0;
                        loop (; ($index3 < $columns); JR.inc('INT', $index3, 1)) {
                        $tempBufferedImageArray[$index3] = $generatedBufferedImageArray[$index2][$index3];
                        $nameEnding = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().appendint_1($index2).append_1($!jf_commonSeps.jf_UNDERSCORE).appendint_1(1).append_1($!jf__ROW).toString_0();
                    }
                    }
                    my $generatedBufferedImage = JR.c('org::allbinary::media::image::ImageUnifierUtil').getInstance_0().getImage_2($tempBufferedImageArray, $imageUnifierProperties);
                    $visitor.visit_3($generatedBufferedImage, $nameEnding, $index);
                }
                }
            } elsif ((JR.same($spriteType, $!jf_HORIZONTAL_ANIMATIONS))) {
            } elsif ((JR.same($spriteType, $!jf_DIRECTIONAL_ANIMATIONS))) {
                my $totalFrames2 = 4;
                my $cellHeight = JR.div($bufferedImage.getHeight_0(), $totalFrames2);
                my $cellWidth = JR.div($bufferedImage.getWidth_0(), $totalAnimations);
                my $columns = $totalAnimations;
                my $rows = $totalFrames2;
                $generatedBufferedImageArray = JR.newArray2($rows, $columns, Any);
                $!jf_logUtil.putF_3('Processing Individual Cells for each Direction', self, $!jf_commonStrings.jf_RUN);
                my $nameEnding = Any;
                my $x = 0;
                my $y = 0;
                {
                    my $index2 = 0;
                    loop (; ($index2 < $rows); JR.inc('INT', $index2, 1)) {
                    $y = JR.i32($cellHeight * $index2);
                    {
                        my $index3 = 0;
                        loop (; ($index3 < $columns); JR.inc('INT', $index3, 1)) {
                        $x = JR.i32($cellWidth * $index3);
                        $generatedBufferedImageArray[$index2][$index3] = $bufferedImage.getSubimage_4(JR.i32($x + $widthReduction), JR.i32($y + $heightReduction), JR.i32($cellWidth - (JR.i32($widthReduction * 2))), JR.i32($cellHeight - (JR.i32($heightReduction * 2))));
                        if ((($increaseWidth != 0) || ($increaseHeight != 0))) {
                            $generatedBufferedImageArray[$index2][$index3] = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0().createBufferedImageAllowTranslate_5($generatedBufferedImageArray[$index2][$index3], JR.i32($cellWidth + $increaseWidth), JR.i32($cellHeight + $increaseHeight), False, True);
                        }
                        $nameEnding = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_DIRECTION_NAME[$index2]).append_1($!jf_commonSeps.jf_UNDERSCORE).appendint_1($index3).toString_0();
                        $visitor.visit_3($generatedBufferedImageArray[$index2][$index3], $nameEnding, $index);
                    }
                    }
                }
                }
                my $imageUnifierProperties = JR.c('org::allbinary::media::image::ImageUnifierProperties').new.jinit_ImageUnifierProperties_0();
                $imageUnifierProperties.setRows_1(JR.c('java::lang::Integer').valueOf_1(1));
                $imageUnifierProperties.setColumns_1(JR.c('java::lang::Integer').valueOf_1($columns));
                my $imageUnifierCell = JR.c('org::allbinary::media::image::ImageUnifierCell').new.jinit_ImageUnifierCell_2(JR.arith('PLUS', JR.c('java::lang::Integer').valueOf_1(JR.i32($cellWidth - (JR.i32(2 * $widthReduction)))), $increaseWidth), JR.c('java::lang::Integer').valueOf_1(JR.i32(JR.i32($cellHeight - (JR.i32(2 * $heightReduction))) + $increaseHeight)));
                $imageUnifierProperties.setImageUnifierCell_1($imageUnifierCell);
                $!jf_logUtil.putF_3('Processing Rows from Cells for each Direction', self, $!jf_commonStrings.jf_RUN);
                {
                    my $index2 = 0;
                    loop (; ($index2 < $rows); JR.inc('INT', $index2, 1)) {
                    $y = JR.i32($cellHeight * $index2);
                    my $tempBufferedImageArray = JR.newArray($columns, Any);
                    {
                        my $index3 = 0;
                        loop (; ($index3 < $columns); JR.inc('INT', $index3, 1)) {
                        $tempBufferedImageArray[$index3] = $generatedBufferedImageArray[$index2][$index3];
                        $nameEnding = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_DIRECTION_NAME[$index2]).append_1($!jf_commonSeps.jf_UNDERSCORE).appendint_1(1).append_1($!jf__ROW).toString_0();
                    }
                    }
                    my $generatedBufferedImage = JR.c('org::allbinary::media::image::ImageUnifierUtil').getInstance_0().getImage_2($tempBufferedImageArray, $imageUnifierProperties);
                    $visitor.visit_3($generatedBufferedImage, $nameEnding, $index);
                }
                }
            }
        }
        }
    }
}


JR.register('org::allbinary::media::image::SpriteSplitterUtil', org::allbinary::media::image::SpriteSplitterUtil);

