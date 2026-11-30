# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageJ2SERotationUtil;
my $jsf_ImageJ2SERotationUtil__instance = Any;

class org::allbinary::media::image::ImageJ2SERotationUtil is java::lang::Object {
    has $.jf_imageUtil is rw = Any;
    has $.jf_imageJ2SEUtil is rw = Any;
    has $.jf_TWO_PIE is rw = 0e0;

    submethod TWEAK() { $jci_ImageJ2SERotationUtil or org::allbinary::media::image::ImageJ2SERotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageJ2SERotationUtil;
        $jci_ImageJ2SERotationUtil = True;
        $jsf_ImageJ2SERotationUtil__instance = JR.c('org::allbinary::media::image::ImageJ2SERotationUtil').new.jinit_ImageJ2SERotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageJ2SERotationUtil or org::allbinary::media::image::ImageJ2SERotationUtil.jclinit; $jsf_ImageJ2SERotationUtil__instance }

    method initFields_ImageJ2SERotationUtil() {
        $!jf_imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        $!jf_imageJ2SEUtil = JR.c('org::allbinary::media::image::ImageJ2SEUtil').getInstance_0();
        $!jf_TWO_PIE = (2.0e0 * JR.c('java::lang::Math').jsget_PI);
        self;
    }
    method getInstance_0() {
        $jci_ImageJ2SERotationUtil or org::allbinary::media::image::ImageJ2SERotationUtil.jclinit;
        return $jsf_ImageJ2SERotationUtil__instance;
    }
    method jinit_ImageJ2SERotationUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageJ2SERotationUtil();
        self;
    }
    method getRotatedImage_2($bufferedImage is copy, $totalAngle is copy) {
        return self.getRotatedImageRadians_2($bufferedImage, JR.ddiv(($!jf_TWO_PIE * JR.d($totalAngle)), 360.0e0));
    }
    method getRotatedImageRadians_2($bufferedImage is copy, $radians is copy) {
        my $newBufferedImage = $!jf_imageUtil.create_2($bufferedImage.getWidth_1(Any), $bufferedImage.getHeight_1(Any));
        return self.drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $newBufferedImage.createGraphics_0(), $radians);
    }
    method drawRotatedImageRadians_4($bufferedImage is copy, $newBufferedImage is copy, $g is copy, $radians is copy) {
        $g.rotate_3($radians, JR.div($newBufferedImage.getWidth_1(Any), 2), JR.div($newBufferedImage.getHeight_1(Any), 2));
        $g.drawImage_6($bufferedImage, 0, 0, $bufferedImage.getWidth_1(Any), $bufferedImage.getHeight_1(Any), Any);
        $g.dispose_0();
        return $newBufferedImage;
    }
    method rotateImage_3($bufferedImage is copy, $newBufferedImage is copy, $totalAngle is copy) {
        my $g = $newBufferedImage.createGraphics_0();
        $g.setBackground_1($!jf_imageJ2SEUtil.jf_TRANSPARENT_COLOR);
        $g.clearRect_4(0, 0, $newBufferedImage.getWidth_0(), $newBufferedImage.getHeight_0());
        return self.drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $g, JR.ddiv(($!jf_TWO_PIE * JR.d($totalAngle)), 360.0e0));
    }
    method createRotatedImage_3($bufferedImage is copy, $newBufferedImage is copy, $totalAngle is copy) {
        my $g = $newBufferedImage.createGraphics_0();
        return self.drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $g, JR.ddiv(($!jf_TWO_PIE * JR.d($totalAngle)), 360.0e0));
    }
    method getRotatedImages_3($bufferedImage is copy, $numberOfFrames is copy, $totalAngle is copy) {
        my $bufferedImageArray = JR.newArray($numberOfFrames, Any);
        my $arc = JR.ddiv((($!jf_TWO_PIE) * JR.d($totalAngle)), 360.0e0);
        my $size = $bufferedImageArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $radians = ((JR.ddiv($arc, JR.d($size))) * JR.d($index));
            $bufferedImageArray[$index] = self.getRotatedImageRadians_2($bufferedImage, $radians);
        }
        }
        return $bufferedImageArray;
    }
    method createSpriteImage_1($bufferedImageArray is copy) {
        my $columns = 9;
        my $rows = 0;
        my $size = $bufferedImageArray.elems;
        if (($size < $columns)) {
            $columns = $size;
        }
        $rows = (JR.idiv($size, $columns));
        if ((JR.irem($size, $columns) != 0)) {
            JR.inc('INT', $rows, 1);
        }
        my $firstBufferedImage = $bufferedImageArray[0];
        my $bufferedImage = $!jf_imageUtil.create_2(JR.arith('MULTIPLY', $firstBufferedImage.getWidth_1(Any), $columns), JR.arith('MULTIPLY', $firstBufferedImage.getHeight_1(Any), $rows));
        my $g = $bufferedImage.createGraphics_0();
        my $columnIndex = 0;
        my $rowIndex = 0;
        my $nextBufferedImage = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if (((JR.idiv($index, 9) != 0) && (JR.irem($index, 9) == 0))) {
                JR.inc('INT', $rowIndex, 1);
                $columnIndex = 0;
            }
            $nextBufferedImage = $bufferedImageArray[$index];
            $g.drawImage_6($nextBufferedImage, JR.arith('MULTIPLY', $nextBufferedImage.getWidth_1(Any), $columnIndex), JR.arith('MULTIPLY', $nextBufferedImage.getHeight_1(Any), $rowIndex), $nextBufferedImage.getWidth_1(Any), $nextBufferedImage.getHeight_1(Any), Any);
            JR.inc('INT', $columnIndex, 1);
        }
        }
        $g.dispose_0();
        return $bufferedImage;
    }
}


JR.register('org::allbinary::media::image::ImageJ2SERotationUtil', org::allbinary::media::image::ImageJ2SERotationUtil);

