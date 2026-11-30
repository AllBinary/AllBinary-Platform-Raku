# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
need playn::core::Callback;
my $jci_ImageModifierUtil;
my $jci_ImageModifierUtil_ImageCopyCallback;

class org::allbinary::media::image::ImageModifierUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_resourceCallbackStrings is rw = Any;
    has $.jf_playnUtil is rw = Any;
    has $.jf_alphaArray is rw = Any;

    submethod TWEAK() { $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageModifierUtil;
        $jci_ImageModifierUtil = True;
    }

    method initFields_ImageModifierUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_resourceCallbackStrings = JR.c('org::microemu::device::ResourceCallbackStrings').getInstance_0();
        $!jf_playnUtil = JR.c('playn::html::HTMLPlaynUtil').getInstance_0();
        self;
    }

    method jinit_ImageModifierUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageModifierUtil();
        self;
    }
    method getInstanceOrCreate_0() {
        $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit;
        return JR.c('org::allbinary::media::image::ImageModifierUtil').new.jinit_ImageModifierUtil_0();
    }
    method setColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
    }
    method changeColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
    }
    method setAlpha_4($originalImage is copy, $image is copy, $imageIndex is copy, $alpha is copy) {
        my $alphaF = JR.f32($alpha);
        my $alphaFloat = JR.f32(JR.ddiv($alphaF, 255.0e0));
        self.setAlphaF_4($originalImage, $image, $imageIndex, $alphaFloat);
    }
    method setAlphaF_4($originalImage is copy, $image is copy, $imageIndex is copy, $alpha is copy) {
        if ($!jf_alphaArray[$imageIndex]) {
            $!jf_alphaArray[$imageIndex] = False;
            self.setAlpha2_4($originalImage, $image, $imageIndex, $alpha);
        }
    }
    method setAlpha2_4($originalImage is copy, $image is copy, $imageIndex is copy, $alpha is copy) {
        my $htmlImage = $image;
        my $canvasImage = $htmlImage.getImage_0();
        my $originalPlaynImage = ($originalImage).getImage_0();
        my $canvas = $!jf_playnUtil.getCanvas_1($canvasImage);
        $canvas.clear_0();
        $canvas.setAlpha_1($alpha);
        $canvas.draw_3($originalPlaynImage, 0, 0);
    }
    method setAlpha3_2($image is copy, $alpha is copy) {
        my $alphaF = $alpha;
        my $alphaFloat = JR.f32(JR.ddiv($alphaF, 255.0e0));
        my $htmlImage = $image;
        my $canvasImage = $htmlImage.getImage_0();
        my $canvas = $!jf_playnUtil.getCanvas_1($canvasImage);
        $canvas.setAlpha_1($alphaFloat);
    }
    method getImageArray_1($originalImageArray is copy) {
        my $size = $originalImageArray.elems;
        $!jf_alphaArray = JR.newArray($size, False);
        my $imageArray = JR.newArray($size, Any);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $imageArray[$index] = $originalImageArray[$index];
            self.handleImage_3($imageArray, $index, $originalImageArray[$index]);
        }
        }
        return $imageArray;
    }
    method handleImage_3($imageArray is copy, $index is copy, $image is copy) {
        my $image3 = ($image).getImage_0();
        if ((($image3).defined)) {
            if ((($image3.isReady_0() || (JR.arith('PLUS', $image3.width_0(), $image3.height_0()) <= 0)) || (JR.same($image.getName_0(), $!jf_resourceCallbackStrings.jf_FROM_DATA)))) {
                self.copy_4($imageArray, $index, $image, $image3);
            } else {
                my $callback = JR.c('org::allbinary::media::image::ImageModifierUtil_ImageCopyCallback').new.jinit_ImageModifierUtil_ImageCopyCallback_5(self, $imageArray, $index, $image, $image3);
                $image3.addCallback_1($callback);
            }
        } else {
            $!jf_logUtil.putF_3((JR.s($!jf_resourceCallbackStrings.jf_NULL) ~ JR.str($image.isMutable_0())), self, $!jf_resourceCallbackStrings.jf_HANDLE_IMAGE);
        }
    }
    method copy_4($imageArray is copy, $index is copy, $image is copy, $image3 is copy) {
        {
            my $image2 = JR.c('javax::microedition::lcdui::Image').createImageWH_2(JR.d2i($image3.width_0()), JR.d2i($image3.height_0()));
            my $graphics = $image2.getGraphics_0();
            $graphics.drawImage_4($image, 0, 0, JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT);
            $imageArray[$index] = $image2;
            CATCH { default {
                my $jcaughtN81836 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81836, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81836;
            $!jf_logUtil.putF_3((JR.s($!jf_commonStrings.jf_EXCEPTION_LABEL) ~ JR.s($!jf_resourceCallbackStrings.jf_DONE)), self, $!jf_resourceCallbackStrings.jf_HANDLE_IMAGE);
                } else {
                    JR.throw($jcaughtN81836);
                }
            } }
        }
    }
    method reset_0() {
        my $size = $!jf_alphaArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_alphaArray[$index] = True;
        }
        }
    }
}

class org::allbinary::media::image::ImageModifierUtil_ImageCopyCallback is java::lang::Object does playn::core::Callback {
    has $.jf_imageModifierUtil is rw = Any;
    has $.jf_imageArray is rw = Any;
    has $.jf_index is rw = 0;
    has $.jf_image is rw = Any;
    has $.jf_image3 is rw = Any;

    submethod TWEAK() { $jci_ImageModifierUtil_ImageCopyCallback or org::allbinary::media::image::ImageModifierUtil_ImageCopyCallback.jclinit; }

    method jclinit() {
        return if $jci_ImageModifierUtil_ImageCopyCallback;
        $jci_ImageModifierUtil_ImageCopyCallback = True;
    }

    method initFields_ImageModifierUtil_ImageCopyCallback() {
        self;
    }
        method jinit_ImageModifierUtil_ImageCopyCallback_5($imageModifierUtil is copy, $imageArray is copy, $index is copy, $image is copy, $image3 is copy) {
            self.jinit_Object_0();
            self.initFields_ImageModifierUtil_ImageCopyCallback();
            $!jf_imageModifierUtil = $imageModifierUtil;
            $!jf_imageArray = $imageArray;
            $!jf_index = $index;
            $!jf_image = $image;
            $!jf_image3 = $image3;
            self;
        }
        method onSuccess_1($resource is copy) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $resourceCallbackStrings = $!jf_imageModifierUtil.jf_resourceCallbackStrings;
            $logUtil.putF_3((JR.s($resourceCallbackStrings.jf_DONE) ~ JR.s($!jf_image.getName_0())), self, $resourceCallbackStrings.jf_HANDLE_IMAGE);
            $!jf_imageModifierUtil.copy_4($!jf_imageArray, $!jf_index, $!jf_image, $!jf_image3);
        }
        method onFailure_1($e is copy) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $resourceCallbackStrings = $!jf_imageModifierUtil.jf_resourceCallbackStrings;
            $logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_imageModifierUtil.jf_commonStrings.jf_EXCEPTION_LABEL).append_1($resourceCallbackStrings.jf_ERROR).append_1($!jf_image.getName_0()).toString_0(), self, $resourceCallbackStrings.jf_HANDLE_IMAGE, $e);
        }
}


JR.register('org::allbinary::media::image::ImageModifierUtil', org::allbinary::media::image::ImageModifierUtil);
JR.register('org::allbinary::media::image::ImageModifierUtil_ImageCopyCallback', org::allbinary::media::image::ImageModifierUtil_ImageCopyCallback);

