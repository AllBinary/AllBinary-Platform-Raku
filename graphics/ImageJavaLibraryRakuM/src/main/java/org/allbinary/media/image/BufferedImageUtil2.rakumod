# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_BufferedImageUtil2;
my $jsf_BufferedImageUtil2__instance = Any;

class org::allbinary::media::image::BufferedImageUtil2 is java::lang::Object {
    has $.jf_imageUtil is rw = Any;

    submethod TWEAK() { $jci_BufferedImageUtil2 or org::allbinary::media::image::BufferedImageUtil2.jclinit; }

    method jclinit() {
        return if $jci_BufferedImageUtil2;
        $jci_BufferedImageUtil2 = True;
        $jsf_BufferedImageUtil2__instance = JR.c('org::allbinary::media::image::BufferedImageUtil2').new.jinit_BufferedImageUtil2_0();
    }
    method jsget_instance() is rw { $jci_BufferedImageUtil2 or org::allbinary::media::image::BufferedImageUtil2.jclinit; $jsf_BufferedImageUtil2__instance }

    method initFields_BufferedImageUtil2() {
        $!jf_imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        self;
    }

    method jinit_BufferedImageUtil2_0() {
        self.jinit_Object_0();
        self.initFields_BufferedImageUtil2();
        self;
    }
    method getInstance_0() {
        $jci_BufferedImageUtil2 or org::allbinary::media::image::BufferedImageUtil2.jclinit;
        return $jsf_BufferedImageUtil2__instance;
    }
    method createSpriteImage_1($bufferedImageArray is copy) {
        my $columns = $bufferedImageArray.elems;
        my $max = $columns;
        my $rows = 0;
        if (($bufferedImageArray.elems < $columns)) {
            $columns = $bufferedImageArray.elems;
        }
        $rows = (JR.idiv($bufferedImageArray.elems, $columns));
        if ((JR.irem($bufferedImageArray.elems, $columns) != 0)) {
            JR.inc('INT', $rows, 1);
        }
        my $bufferedImage = $!jf_imageUtil.create_2(JR.arith('MULTIPLY', $bufferedImageArray[0].getWidth_1(Any), $columns), JR.arith('MULTIPLY', $bufferedImageArray[0].getHeight_1(Any), $rows));
        my $g = $bufferedImage.createGraphics_0();
        my $columnIndex = 0;
        my $rowIndex = 0;
        {
            my $index = 0;
            loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
            if (((JR.idiv($index, $max) != 0) && (JR.irem($index, $max) == 0))) {
                JR.inc('INT', $rowIndex, 1);
                $columnIndex = 0;
            }
            $g.drawImage_6($bufferedImageArray[$index], JR.arith('MULTIPLY', $bufferedImageArray[$index].getWidth_1(Any), $columnIndex), JR.arith('MULTIPLY', $bufferedImageArray[$index].getHeight_1(Any), $rowIndex), $bufferedImageArray[$index].getWidth_1(Any), $bufferedImageArray[$index].getHeight_1(Any), Any);
            JR.inc('INT', $columnIndex, 1);
        }
        }
        $g.dispose_0();
        return $bufferedImage;
    }
}


JR.register('org::allbinary::media::image::BufferedImageUtil2', org::allbinary::media::image::BufferedImageUtil2);

