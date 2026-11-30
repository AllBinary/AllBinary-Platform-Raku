# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageModifierUtil;
my $jsf_ImageModifierUtil__instance = Any;

class org::allbinary::media::image::ImageModifierUtil is java::lang::Object {
    has $.jf_imageUtil is rw = Any;
    has $.jf_colorArray is rw = Any;

    submethod TWEAK() { $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageModifierUtil;
        $jci_ImageModifierUtil = True;
        $jsf_ImageModifierUtil__instance = JR.c('org::allbinary::media::image::ImageModifierUtil').new.jinit_ImageModifierUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit; $jsf_ImageModifierUtil__instance }

    method initFields_ImageModifierUtil() {
        $!jf_imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        $!jf_colorArray = JR.newArray(1, 0);
        self;
    }

    method jinit_ImageModifierUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageModifierUtil();
        self;
    }
    method getInstanceOrCreate_0() {
        $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit;
        return $jsf_ImageModifierUtil__instance;
    }
    method setBasicColorP_1($basicColor is copy) {
    }
    method setColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
        my $newBufferedImage = $!jf_imageUtil.getBufferedImage_1($image);
        my $r = $basicColor.jf_red;
        my $g = $basicColor.jf_green;
        my $b = $basicColor.jf_blue;
        my $width = $image.getWidth_0();
        my $height = $image.getHeight_0();
        my $colorModel = Any;
        my $dataElements = Any;
        my $ax = 0;
        my $rx = 0;
        my $gx = 0;
        my $bx = 0;
        {
            my $index = 0;
            loop (; ($index < $width); JR.inc('INT', $index, 1)) {
            {
                my $index2 = 0;
                loop (; ($index2 < $height); JR.inc('INT', $index2, 1)) {
                $colorModel = $newBufferedImage.getColorModel_0();
                $dataElements = $newBufferedImage.getRaster_0().getDataElements_3($index, $index2, Any);
                $ax = $colorModel.getAlpha_1($dataElements);
                $rx = $colorModel.getRed_1($dataElements);
                $gx = $colorModel.getGreen_1($dataElements);
                $bx = $colorModel.getBlue_1($dataElements);
                if (((($rx != 0) || ($gx != 0)) || ($bx != 0))) {
                    $newBufferedImage.setRGB_3($index, $index2, ((((JR.shl($ax, 24)) +| (JR.shl($r, 16))) +| (JR.shl($g, 8))) +| ($b)));
                }
            }
            }
        }
        }
    }
    method changeColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
        my $newBufferedImage = $!jf_imageUtil.getBufferedImage_1($image);
        my $MAX = 255.0e0;
        my $r = JR.f32(JR.ddiv((JR.f32($basicColor.jf_red)), $MAX));
        my $g = JR.f32(JR.ddiv((JR.f32($basicColor.jf_green)), $MAX));
        my $b = JR.f32(JR.ddiv((JR.f32($basicColor.jf_blue)), $MAX));
        my $width = $image.getWidth_0();
        my $height = $image.getHeight_0();
        my $colorModel = Any;
        my $dataElements = Any;
        my $ax = 0;
        my $rx = 0;
        my $gx = 0;
        my $bx = 0;
        {
            my $index = 0;
            loop (; ($index < $width); JR.inc('INT', $index, 1)) {
            {
                my $index2 = 0;
                loop (; ($index2 < $height); JR.inc('INT', $index2, 1)) {
                $colorModel = $newBufferedImage.getColorModel_0();
                $dataElements = $newBufferedImage.getRaster_0().getDataElements_3($index, $index2, Any);
                $ax = $colorModel.getAlpha_1($dataElements);
                $rx = $colorModel.getRed_1($dataElements);
                $gx = $colorModel.getGreen_1($dataElements);
                $bx = $colorModel.getBlue_1($dataElements);
                $rx = JR.d2i(JR.f32($rx * $r));
                $gx = JR.d2i(JR.f32($gx * $g));
                $bx = JR.d2i(JR.f32($bx * $b));
                $newBufferedImage.setRGB_3($index, $index2, ((((JR.shl($ax, 24)) +| (JR.shl($rx, 16))) +| (JR.shl($gx, 8))) +| ($bx)));
            }
            }
        }
        }
    }
    method setAlpha_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $alphaInt is copy) {
        my $alpha = JR.i8($alphaInt);
        my $newBufferedImage = $!jf_imageUtil.getBufferedImage_1($image);
        my $width = $image.getWidth_0();
        my $height = $image.getHeight_0();
        my $raster = $newBufferedImage.getAlphaRaster_0();
        {
            my $index = 0;
            loop (; ($index < $width); JR.inc('INT', $index, 1)) {
            {
                my $index2 = 0;
                loop (; ($index2 < $height); JR.inc('INT', $index2, 1)) {
                $raster.getPixel_3($index, $index2, $!jf_colorArray);
                $!jf_colorArray[0] = ($alpha +& $!jf_colorArray[0]);
                $raster.setPixel_3($index, $index2, $!jf_colorArray);
            }
            }
        }
        }
    }
    method getImageArray_1($originalImageArray is copy) {
        {
            my $newImageArray = JR.newArray($originalImageArray.elems, Any);
            my $size = $newImageArray.elems;
            my $originalImage = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $originalImage = $originalImageArray[$index];
                my $image = JR.c('org::allbinary::media::image::ImageCreationUtil').getInstance_0().createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0());
                $image.getGraphics_0().drawImage_4($originalImage, 0, 0, JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT);
                $newImageArray[$index] = $image;
            }
            }
            return $newImageArray;
            CATCH { default {
                my $jcaughtN75001 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75001, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75001;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, 'getImageArray', $e);
            return $originalImageArray;
                } else {
                    JR.throw($jcaughtN75001);
                }
            } }
        }
    }
    method handleImage_3($imageArray is copy, $index is copy, $image is copy) {
    }
    method reset_0() {
    }
}


JR.register('org::allbinary::media::image::ImageModifierUtil', org::allbinary::media::image::ImageModifierUtil);

