# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
my $jci_ChangedPixelsUtil;
my $jsf_ChangedPixelsUtil__START_X = 0;
my $jsf_ChangedPixelsUtil__START_Y = 0;
my $jsf_ChangedPixelsUtil__OFFSET = 0;
my $jsf_ChangedPixelsUtil__SCAN_SIZE = 0;
my $jsf_ChangedPixelsUtil__CLEAR_INT_ARRAY = Any;

class org::allbinary::media::image::comparison::ChangedPixelsUtil is java::lang::Object {

    submethod TWEAK() { $jci_ChangedPixelsUtil or org::allbinary::media::image::comparison::ChangedPixelsUtil.jclinit; }

    method jclinit() {
        return if $jci_ChangedPixelsUtil;
        $jci_ChangedPixelsUtil = True;
        $jsf_ChangedPixelsUtil__CLEAR_INT_ARRAY = JR.newArray(JR.i32(1800 * 1600), 0);
    }
    method jsget_START_X() is rw { $jci_ChangedPixelsUtil or org::allbinary::media::image::comparison::ChangedPixelsUtil.jclinit; $jsf_ChangedPixelsUtil__START_X }
    method jsget_START_Y() is rw { $jci_ChangedPixelsUtil or org::allbinary::media::image::comparison::ChangedPixelsUtil.jclinit; $jsf_ChangedPixelsUtil__START_Y }
    method jsget_OFFSET() is rw { $jci_ChangedPixelsUtil or org::allbinary::media::image::comparison::ChangedPixelsUtil.jclinit; $jsf_ChangedPixelsUtil__OFFSET }
    method jsget_SCAN_SIZE() is rw { $jci_ChangedPixelsUtil or org::allbinary::media::image::comparison::ChangedPixelsUtil.jclinit; $jsf_ChangedPixelsUtil__SCAN_SIZE }
    method jsget_CLEAR_INT_ARRAY() is rw { $jci_ChangedPixelsUtil or org::allbinary::media::image::comparison::ChangedPixelsUtil.jclinit; $jsf_ChangedPixelsUtil__CLEAR_INT_ARRAY }

    method initFields_ChangedPixelsUtil() {
        self;
    }
    method jinit_ChangedPixelsUtil_0() {
        self.jinit_Object_0();
        self.initFields_ChangedPixelsUtil();
        self;
    }
    method generateBufferedImageChacheables_1($imageComparisonInfo is copy) {
        $jci_ChangedPixelsUtil or org::allbinary::media::image::comparison::ChangedPixelsUtil.jclinit;
        my $bufferedImageCacheables = Any;
        my $originalBufferedImage = $imageComparisonInfo.getBufferedImages_0()[0];
        $bufferedImageCacheables = JR.newArray(2, Any);
        my $bufferedImageInfo = JR.c('org::allbinary::media::image::cache::BufferedImageInfoFactory').getInstance_3($imageComparisonInfo.jf_imageWidth, $imageComparisonInfo.jf_imageHeight, $originalBufferedImage.getType_0());
        my $poolInterface = JR.c('org::allbinary::media::image::cache::BufferedImagePoolSingleton').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $bufferedImageCacheables.elems); JR.inc('INT', $index, 1)) {
            my $bufferedImageCacheable = $poolInterface.remove_1($bufferedImageInfo);
            $bufferedImageCacheables[$index] = $bufferedImageCacheable;
            $bufferedImageCacheables[$index].getBufferedImage_0().setRGB_7($jsf_ChangedPixelsUtil__START_X, $jsf_ChangedPixelsUtil__START_Y, $bufferedImageInfo.getWidth_0(), $bufferedImageInfo.getHeight_0(), $jsf_ChangedPixelsUtil__CLEAR_INT_ARRAY, $jsf_ChangedPixelsUtil__OFFSET, $jsf_ChangedPixelsUtil__SCAN_SIZE);
        }
        }
        my $vector = $imageComparisonInfo.getNonMatchingPixelVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $pixelDelta = $vector.get_1($index);
            if ((!($pixelDelta.getColorDelta_0()).defined)) {
                JR.c('java::lang::System').jsget_out.print_1('ColorDelta');
                JR.c('java::lang::System').exit_1(0);
            }
            $bufferedImageCacheables[0].getBufferedImage_0().setRGB_3($pixelDelta.getPoint_0().getX_0(), $pixelDelta.getPoint_0().getY_0(), $pixelDelta.getColorDelta_0().getRgb1_0());
            $bufferedImageCacheables[1].getBufferedImage_0().setRGB_3($pixelDelta.getPoint_0().getX_0(), $pixelDelta.getPoint_0().getY_0(), $pixelDelta.getColorDelta_0().getRgb2_0());
        }
        }
        return $bufferedImageCacheables;
    }
}


JR.register('org::allbinary::media::image::comparison::ChangedPixelsUtil', org::allbinary::media::image::comparison::ChangedPixelsUtil);

