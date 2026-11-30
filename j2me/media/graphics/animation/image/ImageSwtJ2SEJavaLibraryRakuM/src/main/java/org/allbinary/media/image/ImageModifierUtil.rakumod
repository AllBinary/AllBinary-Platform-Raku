# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageModifierUtil;
my $jsf_ImageModifierUtil__instance = Any;

class org::allbinary::media::image::ImageModifierUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_imageCopyUtil is rw = Any;
    has $.jf_features is rw = Any;

    submethod TWEAK() { $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageModifierUtil;
        $jci_ImageModifierUtil = True;
        $jsf_ImageModifierUtil__instance = JR.c('org::allbinary::media::image::ImageModifierUtil').new.jinit_ImageModifierUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit; $jsf_ImageModifierUtil__instance }

    method initFields_ImageModifierUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_imageCopyUtil = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0();
        $!jf_features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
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
        my $newBufferedImage = Any;
        if ($image.isMutable_0()) {
            my $swtImage = $image;
            $newBufferedImage = $swtImage.getImage_0();
        } else {
            my $swtImage = $image;
            $newBufferedImage = $swtImage.getImage_0();
        }
        my $r = $basicColor.jf_red;
        my $g = $basicColor.jf_green;
        my $b = $basicColor.jf_blue;
        my $width = $image.getWidth_0();
        my $height = $image.getHeight_0();
        my $imageData = $newBufferedImage.getImageData_0();
        if (($imageData.jf_depth == 24)) {
            my $rx = 0;
            my $gx = 0;
            my $bx = 0;
            my $index3 = 0;
            {
                my $index = 0;
                loop (; ($index < $width); JR.inc('INT', $index, 1)) {
                {
                    my $index2 = 0;
                    loop (; ($index2 < $height); JR.inc('INT', $index2, 1)) {
                    $index3 = JR.i32((JR.i32($index2 * $imageData.jf_bytesPerLine)) + (JR.i32($index * 4)));
                    $rx = JR.shl((JR.bitop('BINARY_AND', $imageData.jf_data[$index3], JR.i32(0xFF))), 16);
                    $gx = JR.shl((JR.bitop('BINARY_AND', $imageData.jf_data[JR.i32($index3 + 1)], JR.i32(0xFF))), 8);
                    $bx = (JR.bitop('BINARY_AND', $imageData.jf_data[JR.i32($index3 + 2)], JR.i32(0xFF)));
                    if (((($rx != 0) || ($gx != 0)) || ($bx != 0))) {
                        $imageData.jf_data[$index3] = JR.i8($r);
                        $imageData.jf_data[JR.i32($index3 + 1)] = JR.i8($g);
                        $imageData.jf_data[JR.i32($index3 + 2)] = JR.i8($b);
                    }
                }
                }
            }
            }
        }
    }
    method changeColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
        if ($!jf_features.isFeature_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)) {
            if (($image.getType_0() >= JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_TYPE)) {
                my $openGLESImage = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getOpenGLESImage_1($image);
                $openGLESImage.jf_imageProcessor = JR.c('org::allbinary::image::opengles::ModifierOpenGLESImageProcessor').getInstance_0();
                $openGLESImage.jf_openGLESImageProperties.jf_redf = $basicColor.getRedComponent_0();
                $openGLESImage.jf_openGLESImageProperties.jf_greenf = $basicColor.getGreenComponent_0();
                $openGLESImage.jf_openGLESImageProperties.jf_bluef = $basicColor.getBlueComponent_0();
                return;
            }
        }
        my $newBufferedImage = Any;
        if ($image.isMutable_0()) {
            my $swtImage = $image;
            $newBufferedImage = $swtImage.getImage_0();
        } else {
            my $swtImage = $image;
            $newBufferedImage = $swtImage.getImage_0();
        }
        my $MAX = 255.0e0;
        my $r = JR.f32(JR.ddiv((JR.f32($basicColor.jf_red)), $MAX));
        my $g = JR.f32(JR.ddiv((JR.f32($basicColor.jf_green)), $MAX));
        my $b = JR.f32(JR.ddiv((JR.f32($basicColor.jf_blue)), $MAX));
        my $rx = 0;
        my $gx = 0;
        my $bx = 0;
        my $imageData = $newBufferedImage.getImageData_0();
        if (($imageData.jf_depth == 24)) {
            my $size = $imageData.jf_data.elems;
            {
                my $index = 0;
                loop (; ($index < $size); $index = JR.i32($index + 4)) {
                $rx = JR.shl((JR.bitop('BINARY_AND', $imageData.jf_data[$index], JR.i32(0xFF))), 16);
                $gx = JR.shl((JR.bitop('BINARY_AND', $imageData.jf_data[JR.i32($index + 1)], JR.i32(0xFF))), 8);
                $bx = (JR.bitop('BINARY_AND', $imageData.jf_data[JR.i32($index + 2)], JR.i32(0xFF)));
                $rx = JR.d2i(JR.f32($rx * $r));
                $gx = JR.d2i(JR.f32($gx * $g));
                $bx = JR.d2i(JR.f32($bx * $b));
                $imageData.jf_data[$index] = JR.i8($rx);
                $imageData.jf_data[JR.i32($index + 1)] = JR.i8($gx);
                $imageData.jf_data[JR.i32($index + 2)] = JR.i8($bx);
            }
            }
        }
    }
    method setAlpha_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $alphaInt is copy) {
        if ($!jf_features.isFeature_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)) {
            if (($image.getType_0() >= JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_TYPE)) {
                my $openGLESImage = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getOpenGLESImage_1($image);
                $openGLESImage.jf_imageProcessor = JR.c('org::allbinary::image::opengles::ModifierOpenGLESImageProcessor').getInstance_0();
                $openGLESImage.jf_openGLESImageProperties.jf_alphaf = JR.f32(JR.ddiv((JR.f32($alphaInt)), JR.f32(255.0e0)));
                return;
            }
        }
        self.setAlphaSWT_2($image, $alphaInt);
    }
    method setAlphaSWT_2($image is copy, $alphaInt is copy) {
        my $alpha = JR.i8($alphaInt);
        my $newBufferedImage = Any;
        if ($image.isMutable_0()) {
            my $swtImage = $image;
            $newBufferedImage = $swtImage.getImage_0();
        } else {
            my $swtImage = $image;
            $newBufferedImage = $swtImage.getImage_0();
        }
        $newBufferedImage.getImageData_0().jf_alpha = $alpha;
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
                my $image = $!jf_imageCopyUtil.createImage_1($originalImage);
                $newImageArray[$index] = $image;
            }
            }
            return $newImageArray;
            CATCH { default {
                my $jcaughtN78402 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78402, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78402;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, 'getImageArray', $e);
            return $originalImageArray;
                } else {
                    JR.throw($jcaughtN78402);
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

