# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageComparator;

class org::allbinary::media::image::comparison::ImageComparator is java::lang::Object {
    has $.jf_imageComparatorConstraintsInterface is rw = Any;

    submethod TWEAK() { $jci_ImageComparator or org::allbinary::media::image::comparison::ImageComparator.jclinit; }

    method jclinit() {
        return if $jci_ImageComparator;
        $jci_ImageComparator = True;
    }

    method initFields_ImageComparator() {
        self;
    }
    method jinit_ImageComparator_1($imageComparatorConstraintsInterface is copy) {
        self.jinit_Object_0();
        self.initFields_ImageComparator();
        $!jf_imageComparatorConstraintsInterface = $imageComparatorConstraintsInterface;
        self;
    }
    method process_2($imageComparisonInfo is copy, $point is copy) {
        my $isCollsionWithAvoidRectangles = $!jf_imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles_1($point);
        if ((!$isCollsionWithAvoidRectangles)) {
            my $rgb1 = $imageComparisonInfo.getBufferedImages_0()[0].getRGB_2($point.getX_0(), $point.getY_0());
            my $rgb2 = $imageComparisonInfo.getBufferedImages_0()[1].getRGB_2($point.getX_0(), $point.getY_0());
            my $automaticCacheInterface = JR.c('org::allbinary::graphics::color::ColorCacheFactory').getInstance_0();
            my $colorInteger = JR.c('java::lang::Integer').valueOf_1($rgb1);
            my $colorCacheable = $automaticCacheInterface.get_1($colorInteger);
            my $color = $colorCacheable.getColor_0();
            my $colorInteger2 = JR.c('java::lang::Integer').valueOf_1($rgb2);
            my $colorCacheable2 = $automaticCacheInterface.get_1($colorInteger);
            my $color2 = $colorCacheable.getColor_0();
            if (($!jf_imageComparatorConstraintsInterface.isColorAllowed_3(0, $point, $color) || $!jf_imageComparatorConstraintsInterface.isColorAllowed_3(1, $point, $color2))) {
                if ((JR.c('java::lang::Math').abs_1(JR.i32($rgb1 - $rgb2)) <= $imageComparisonInfo.getTolerance_0())) {
                    JR.inc('INT', $imageComparisonInfo.jf_pixelsThatMatch, 1);
                } else {
                    $imageComparisonInfo.add_1(JR.c('org::allbinary::media::image::comparison::pixel::PixelDeltaFactory').getInstance_4($point.getX_0(), $point.getY_0(), $rgb1, $rgb2));
                }
            }
        } else {
            JR.inc('INT', $imageComparisonInfo.jf_pixelsIgnored, 1);
        }
    }
    method compare_5($bufferedImage1 is copy, $bufferedImage2 is copy, $frameOne is copy, $frameTwo is copy, $tolerance is copy) {
        return self.compare_6($bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method compare_6($bufferedImage1 is copy, $bufferedImage2 is copy, $frameOne is copy, $frameTwo is copy, $tolerance is copy, $name is copy) {
        if (((!($bufferedImage1).defined) || (!($bufferedImage2).defined))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Input images must not be null.'));
        }
        my $imageComparisonInfo = JR.c('org::allbinary::media::image::comparison::ImageComparisonResult').new.jinit_ImageComparisonResult_6($name, $bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance);
        {
            my $indexY = 0;
            loop (; ($indexY < $imageComparisonInfo.jf_imageHeight); JR.inc('INT', $indexY, 1)) {
            {
                my $indexX = 0;
                loop (; ($indexX < $imageComparisonInfo.jf_imageWidth); JR.inc('INT', $indexX, 1)) {
                self.process_2($imageComparisonInfo, JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($indexX, $indexY));
                if (($imageComparisonInfo.getNonMatchingPixelVector_0().size_0() > $!jf_imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas_0())) {
                    last;
                }
            }
            }
        }
        }
        return $imageComparisonInfo;
    }
}


JR.register('org::allbinary::media::image::comparison::ImageComparator', org::allbinary::media::image::comparison::ImageComparator);

