# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageJ2MEScaleUtil;
my $jsf_ImageJ2MEScaleUtil__instance = Any;

class org::allbinary::media::image::ImageJ2MEScaleUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageJ2MEScaleUtil or org::allbinary::media::image::ImageJ2MEScaleUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageJ2MEScaleUtil;
        $jci_ImageJ2MEScaleUtil = True;
        $jsf_ImageJ2MEScaleUtil__instance = JR.c('org::allbinary::media::image::ImageJ2MEScaleUtil').new.jinit_ImageJ2MEScaleUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageJ2MEScaleUtil or org::allbinary::media::image::ImageJ2MEScaleUtil.jclinit; $jsf_ImageJ2MEScaleUtil__instance }

    method initFields_ImageJ2MEScaleUtil() {
        self;
    }
    method getInstance_0() {
        $jci_ImageJ2MEScaleUtil or org::allbinary::media::image::ImageJ2MEScaleUtil.jclinit;
        return $jsf_ImageJ2MEScaleUtil__instance;
    }
    method jinit_ImageJ2MEScaleUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageJ2MEScaleUtil();
        self;
    }
    method scaleArray_3($images is copy, $width is copy, $height is copy) {
        my $scaledImages = JR.newArray($images.elems, Any);
        {
            my $index = $images.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $scaledImages[$index] = self.scale_3($images[$index], $width, $height);
        }
        }
        return $scaledImages;
    }
    method scale_3($image is copy, $width is copy, $height is copy) {
        my $sourceWidth = $image.getWidth_0();
        my $sourceHeight = $image.getHeight_0();
        my $originalData = JR.newArray(JR.i32($image.getWidth_0() * $image.getHeight_0()), 0);
        $image.getRGB_7($originalData, 0, $image.getWidth_0(), 0, 0, $image.getWidth_0(), $image.getHeight_0());
        my $scaledData = JR.newArray(JR.i32($width * $height), 0);
        my $heightRatioFactor = JR.idiv((JR.i32(8 * $sourceHeight)), $height);
        my $widthRatioFactor = JR.idiv((JR.i32(8 * $sourceWidth)), $width);
        my $scaledIndex = JR.i32($scaledData.elems - 1);
        my $dx = 0;
        my $dy = 0;
        {
            my $index = $height;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $dy = JR.shr((JR.i32($index * $heightRatioFactor)), 3);
            {
                my $index2 = $width;
                loop (; (JR.inc('INT', $index2, -1) >= 0); ) {
                $dx = JR.shr((JR.i32($index2 * $widthRatioFactor)), 3);
                $scaledData[JR.postInc('INT', $scaledIndex, -1)] = $originalData[JR.i32((JR.i32($sourceWidth * $dy)) + $dx)];
            }
            }
        }
        }
        my $scaledImage = JR.c('javax::microedition::lcdui::Image').createRGBImage_4($scaledData, $width, $height, True);
        return $scaledImage;
    }
}


JR.register('org::allbinary::media::image::ImageJ2MEScaleUtil', org::allbinary::media::image::ImageJ2MEScaleUtil);

