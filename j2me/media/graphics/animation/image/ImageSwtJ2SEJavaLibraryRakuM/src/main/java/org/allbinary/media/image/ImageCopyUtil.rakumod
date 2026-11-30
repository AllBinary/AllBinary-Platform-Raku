# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCopyUtil;
my $jsf_ImageCopyUtil__instance = Any;

class org::allbinary::media::image::ImageCopyUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_gameFeatureFactory is rw = Any;
    has $.jf_features is rw = Any;
    has $.jf_openGLFeatureFactory is rw = Any;
    has $.jf_openGLUtil is rw = Any;
    has $.jf_openGLESImageExclusionUtil is rw = Any;
    has $.jf_NO_COPY is rw = Any;
    has $.jf_UNABLE is rw = Any;
    has $.jf_INFORMATION is rw = Any;
    has $.jf_LEADERBOARD is rw = Any;

    submethod TWEAK() { $jci_ImageCopyUtil or org::allbinary::media::image::ImageCopyUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageCopyUtil;
        $jci_ImageCopyUtil = True;
        $jsf_ImageCopyUtil__instance = JR.c('org::allbinary::media::image::ImageCopyUtil').new.jinit_ImageCopyUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageCopyUtil or org::allbinary::media::image::ImageCopyUtil.jclinit; $jsf_ImageCopyUtil__instance }

    method initFields_ImageCopyUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
        $!jf_features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        $!jf_openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        $!jf_openGLUtil = JR.c('org::allbinary::graphics::opengles::OpenGLUtil').getInstance_0();
        $!jf_openGLESImageExclusionUtil = JR.c('org::allbinary::image::opengles::OpenGLESImageExclusionUtil').getInstance_0();
        $!jf_NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored';
        $!jf_UNABLE = 'Unable to scale image without dimensions';
        $!jf_INFORMATION = 'about_';
        $!jf_LEADERBOARD = 'leaderboard';
        self;
    }
    method getInstance_0() {
        $jci_ImageCopyUtil or org::allbinary::media::image::ImageCopyUtil.jclinit;
        return $jsf_ImageCopyUtil__instance;
    }
    method jinit_ImageCopyUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageCopyUtil();
        self;
    }
    method createImageForRotation_1($originalImage is copy) {
        if ($!jf_features.isFeature_1($!jf_openGLFeatureFactory.jf_OPENGL)) {
            my $image = $originalImage;
            $image = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').addImage_2($!jf_openGLUtil, $image);
            return $image;
        } else {
            return self.createImage_1($originalImage);
        }
    }
    method createImage_1($originalImage is copy) {
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.putF_3($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            return $originalImage;
        }
        my $originalImage2 = $originalImage;
        if ($!jf_features.isFeature_1($!jf_openGLFeatureFactory.jf_OPENGL)) {
            if (($originalImage.getType_0() >= JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_TYPE)) {
                my $openGLESImage = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getOpenGLESImage_1($originalImage);
                $originalImage2 = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getBitmapImage_1($openGLESImage);
            }
        }
        my $image = Any;
        if ($originalImage2.isMutable_0()) {
            my $originalMutableImage = $originalImage2;
            $image = JR.c('org::microemu::device::swt::SwtMutableImage').new.jinit_SwtMutableImage_1(JR.c('org::microemu::app::ui::swt::SwtDeviceComponent').createImage_1($originalMutableImage.jf_image.getImageData_0()));
        } else {
            my $originalImmutableImage = $originalImage2;
            $image = JR.c('org::microemu::device::swt::SwtMutableImage').new.jinit_SwtMutableImage_1(JR.c('org::microemu::app::ui::swt::SwtDeviceComponent').createImage_1($originalImmutableImage.jf_image.getImageData_0()));
        }
        $image = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').addImage_2($!jf_openGLUtil, $image);
        return $image;
    }
    method createImageWH_4($originalImage is copy, $width is copy, $height is copy, $mutable is copy) {
        my $originalImage2 = $originalImage;
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.putF_3($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            return $originalImage;
        }
        if ($!jf_features.isFeature_1($!jf_openGLFeatureFactory.jf_OPENGL)) {
            if (JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').isCustomScaling_2($!jf_openGLESImageExclusionUtil, $originalImage)) {
                return self.createImage2_4($originalImage, $width, $height, $mutable);
            }
            if (($originalImage.getType_0() >= JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_TYPE)) {
                my $openGLESImage = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getOpenGLESImage_1($originalImage);
                $originalImage2 = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getBitmapImage_1($openGLESImage);
            }
        }
        my $image = Any;
        if (($originalImage2.isMutable_0() && $mutable)) {
            my $originalMutableImage = $originalImage2;
            if ((($originalMutableImage.getImage_0()).defined)) {
                my $imageData2 = $originalMutableImage.jf_image.getImageData_0();
                my $imageData = $imageData2.scaledTo_2($width, $height);
                $image = JR.c('org::microemu::device::swt::SwtMutableImage').new.jinit_SwtMutableImage_1(JR.c('org::microemu::app::ui::swt::SwtDeviceComponent').createImage_1($imageData));
            } else {
                $image = JR.c('org::microemu::device::swt::SwtMutableImage').new.jinit_SwtMutableImage_2($originalMutableImage.getName_0(), JR.c('org::microemu::device::swt::PostLoadSwtMutableImageProcessor').new.jinit_PostLoadSwtMutableImageProcessor_1($originalMutableImage));
            }
        } else {
            my $originalImmutableImage = $originalImage2;
            if ((($originalImmutableImage.getImage_0()).defined)) {
                my $imageData2 = $originalImmutableImage.jf_image.getImageData_0();
                if ((($width > 0) && ($height > 0))) {
                    my $imageData = $imageData2.scaledTo_2($width, $height);
                    $image = JR.c('org::microemu::device::swt::SwtImmutableImage').new.jinit_SwtImmutableImage_2($originalImage.getName_0(), JR.c('org::microemu::app::ui::swt::SwtDeviceComponent').createImage_1($imageData));
                } else {
                    $!jf_logUtil.putF_3($!jf_UNABLE, self, $!jf_commonStrings.jf_CONSTRUCTOR);
                    $image = JR.c('org::microemu::device::swt::SwtImmutableImage').new.jinit_SwtImmutableImage_2($originalImmutableImage.getName_0(), JR.c('org::microemu::device::swt::PostLoadSwtImmutableImageProcessor').new.jinit_PostLoadSwtImmutableImageProcessor_1($originalImmutableImage));
                }
            } else {
                $image = JR.c('org::microemu::device::swt::SwtImmutableImage').new.jinit_SwtImmutableImage_2($originalImmutableImage.getName_0(), JR.c('org::microemu::device::swt::PostLoadSwtImmutableImageProcessor').new.jinit_PostLoadSwtImmutableImageProcessor_1($originalImmutableImage));
            }
        }
        $image = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').addImage_2($!jf_openGLUtil, $image);
        return $image;
    }
    method createImage2_4($originalImage is copy, $width is copy, $height is copy, $mutable is copy) {
        my $originalImage2 = $originalImage;
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.putF_3($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            return $originalImage;
        }
        my $image = Any;
        if ($!jf_features.isFeature_1($!jf_openGLFeatureFactory.jf_OPENGL)) {
            my $displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
            if (($originalImage.getType_0() >= JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_TYPE)) {
                my $openGLESImage = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getOpenGLESImage_1($originalImage);
                my $openGLESImageProperties = $openGLESImage.jf_openGLESImageProperties;
                my $openGLWidth = $openGLESImage.jf_openGLBitmap.getWidth_0();
                my $openGLHeight = $openGLESImage.jf_openGLBitmap.getHeight_0();
                $openGLESImageProperties.jf_scaleX2 = (JR.f32(JR.ddiv((JR.f32($width)), JR.f32($openGLWidth))));
                $openGLESImageProperties.jf_scaleX = $openGLESImageProperties.jf_scaleX2;
                $openGLESImageProperties.jf_scaleY2 = (JR.f32(JR.ddiv((JR.f32($height)), JR.f32($openGLHeight))));
                $openGLESImageProperties.jf_scaleY = $openGLESImageProperties.jf_scaleY2;
                $openGLESImageProperties.jf_scaleX = JR.f32($openGLESImageProperties.jf_scaleX * JR.f32(0.75e0));
                $openGLESImageProperties.jf_scaleY = JR.f32($openGLESImageProperties.jf_scaleY * JR.f32(0.75e0));
                if ((JR.irem($originalImage.getHeight_0(), 2) != 0)) {
                    $openGLESImageProperties.jf_scaleX2 = JR.f32($openGLESImageProperties.jf_scaleX2 + JR.f32(JR.ddiv(JR.f32(1.0e0), JR.f32($openGLWidth))));
                    $openGLESImageProperties.jf_scaleY2 = JR.f32($openGLESImageProperties.jf_scaleY2 + JR.f32(JR.ddiv(JR.f32(1.0e0), JR.f32($openGLHeight))));
                }
                $image = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').asImage_1($openGLESImage);
            } else {
                $image = $originalImage;
                my $openGLESImage = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getOpenGLESImage_1(JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').addImage_2($!jf_openGLUtil, $image));
                my $openGLESImageProperties = $openGLESImage.jf_openGLESImageProperties;
                $openGLESImageProperties.jf_scaleX2 = (JR.f32(JR.ddiv((JR.f32($width)), JR.f32($openGLESImage.getWidth_0()))));
                $openGLESImageProperties.jf_scaleX = $openGLESImageProperties.jf_scaleX2;
                $openGLESImageProperties.jf_scaleY2 = (JR.f32(JR.ddiv((JR.f32($height)), JR.f32($openGLESImage.getHeight_0()))));
                $openGLESImageProperties.jf_scaleY = $openGLESImageProperties.jf_scaleY2;
                if ($image.getName_0().startsWith_1($!jf_INFORMATION)) {
                    $openGLESImage.jf_openGLESImageTranslate = JR.c('org::allbinary::image::opengles::OpenGLESDeviceImageTranslate').new.jinit_OpenGLESDeviceImageTranslate_0();
                    my $openGLESDeviceImageTranslate = $openGLESImage.jf_openGLESImageTranslate;
                    $openGLESDeviceImageTranslate.jf_translateX = JR.f32(JR.ddiv(JR.f32(JR.ddiv(JR.f32($displayInfoSingleton.getLastWidth_0()), JR.f32(1.4e0))), $openGLESImageProperties.jf_scaleX));
                    $openGLESDeviceImageTranslate.jf_translateY = JR.f32(JR.ddiv(JR.f32(JR.idiv($displayInfoSingleton.getLastHeight_0(), 4)), $openGLESImageProperties.jf_scaleY));
                    $openGLESImageProperties.jf_scaleX = JR.f32($openGLESImageProperties.jf_scaleX * JR.f32(0.25e0));
                    $openGLESImageProperties.jf_scaleY = JR.f32($openGLESImageProperties.jf_scaleY * JR.f32(0.25e0));
                } else {
                    $openGLESImageProperties.jf_scaleX = JR.f32($openGLESImageProperties.jf_scaleX * JR.f32(0.75e0));
                    $openGLESImageProperties.jf_scaleY = JR.f32($openGLESImageProperties.jf_scaleY * JR.f32(0.75e0));
                    if ($image.getName_0().startsWith_1($!jf_LEADERBOARD)) {
                        $openGLESImage.jf_openGLESImageTranslate = JR.c('org::allbinary::image::opengles::OpenGLESDeviceImageTranslate').new.jinit_OpenGLESDeviceImageTranslate_0();
                        my $openGLESDeviceImageTranslate = $openGLESImage.jf_openGLESImageTranslate;
                        $openGLESDeviceImageTranslate.jf_translateX = JR.f32(JR.ddiv(JR.f32(JR.idiv(JR.i32(-$displayInfoSingleton.getLastWidth_0()), 40)), $openGLESImageProperties.jf_scaleX));
                    }
                    if ($image.getName_0().startsWith_1($!jf_LEADERBOARD)) {
                    } else {
                        $openGLESImageProperties.jf_scaleX = JR.f32(1.0e0);
                        $openGLESImageProperties.jf_scaleY = JR.f32(1.0e0);
                    }
                }
                $image = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').asImage_1($openGLESImage);
            }
        } else {
            if (($originalImage2.isMutable_0() && $mutable)) {
                my $originalMutableImage = $originalImage2;
                if ((($originalMutableImage.getImage_0()).defined)) {
                    my $imageData2 = $originalMutableImage.jf_image.getImageData_0();
                    my $imageData = $imageData2.scaledTo_2($width, $height);
                    $image = JR.c('org::microemu::device::swt::SwtMutableImage').new.jinit_SwtMutableImage_1(JR.c('org::microemu::app::ui::swt::SwtDeviceComponent').createImage_1($imageData));
                } else {
                    $image = JR.c('org::microemu::device::swt::SwtMutableImage').new.jinit_SwtMutableImage_2($originalMutableImage.getName_0(), JR.c('org::microemu::device::swt::PostLoadSwtMutableImageProcessor').new.jinit_PostLoadSwtMutableImageProcessor_1($originalMutableImage));
                }
            } else {
                my $originalImmutableImage = $originalImage2;
                if ((($originalImmutableImage.getImage_0()).defined)) {
                    my $imageData2 = $originalImmutableImage.jf_image.getImageData_0();
                    my $imageData = $imageData2.scaledTo_2($width, $height);
                    $image = JR.c('org::microemu::device::swt::SwtImmutableImage').new.jinit_SwtImmutableImage_2($originalImage.getName_0(), JR.c('org::microemu::app::ui::swt::SwtDeviceComponent').createImage_1($imageData));
                } else {
                    $image = JR.c('org::microemu::device::swt::SwtImmutableImage').new.jinit_SwtImmutableImage_2($originalImmutableImage.getName_0(), JR.c('org::microemu::device::swt::PostLoadSwtImmutableImageProcessor').new.jinit_PostLoadSwtImmutableImageProcessor_1($originalImmutableImage));
                }
            }
            $image = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').addImage_2($!jf_openGLUtil, $image);
        }
        return $image;
    }
    method createImageScale_3($originalImage is copy, $canvasScale is copy, $resize is copy) {
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.putF_3($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            return $originalImage;
        }
        my $newWidth = JR.d2i((JR.f32(JR.f32($originalImage.getWidth_0()) * $canvasScale)));
        my $newHeight = JR.d2i((JR.f32(JR.f32($originalImage.getHeight_0()) * $canvasScale)));
        if ($resize) {
            if (($newWidth < $newHeight)) {
                $newWidth = $newHeight;
            }
            if (($newHeight < $newWidth)) {
                $newHeight = $newWidth;
            }
        }
        my $image = self.createImageWH_4($originalImage, $newWidth, $newHeight, True);
        if ($image.isMutable_0()) {
            my $originalImageData = ($originalImage.getImage_0()).getImageData_0();
            my $mutableImage2 = $image;
            my $halfWidthDelta = JR.idiv((JR.i32($newWidth - $originalImage.getWidth_0())), 2);
            my $halfHeightDelta = JR.idiv((JR.i32($newHeight - $originalImage.getHeight_0())), 2);
            my $originalPixelArray = JR.newArray(JR.i32($originalImage.getWidth_0() * $originalImage.getHeight_0()), 0);
            my $newPixelArray = JR.newArray(JR.i32($image.getWidth_0() * $image.getHeight_0()), 0);
            my $width = $originalImage.getWidth_0();
            my $height = $originalImage.getHeight_0();
            {
                my $i = 0;
                loop (; ($i < $height); JR.inc('INT', $i, 1)) {
                $originalImageData.getPixels_5(0, $i, $width, $originalPixelArray, (JR.i32($i * $width)));
            }
            }
            {
                my $index = $halfWidthDelta;
                loop (; ($index < $width); JR.inc('INT', $index, 1)) {
                {
                    my $index2 = $halfHeightDelta;
                    loop (; ($index2 < $height); JR.inc('INT', $index2, 1)) {
                    $newPixelArray[JR.i32($index + (JR.i32($index2 * $width)))] = $originalPixelArray[JR.i32((JR.i32($index - $halfWidthDelta)) + (JR.i32((JR.i32($index2 - $halfHeightDelta)) * $width)))];
                }
                }
            }
            }
            ($mutableImage2.getImage_0()).getImageData_0().setPixels_5(0, 0, $image.getWidth_0(), $newPixelArray, 0);
            return $image;
        } else {
            my $originalImmutableImage = $image;
            my $originalImageData = ($originalImage.getImage_0()).getImageData_0();
            my $halfWidthDelta = JR.idiv((JR.i32($newWidth - $originalImage.getWidth_0())), 2);
            my $halfHeightDelta = JR.idiv((JR.i32($newHeight - $originalImage.getHeight_0())), 2);
            my $originalPixelArray = JR.newArray(JR.i32($originalImage.getWidth_0() * $originalImage.getHeight_0()), 0);
            my $newPixelArray = JR.newArray(JR.i32($image.getWidth_0() * $image.getHeight_0()), 0);
            my $width = $originalImage.getWidth_0();
            my $height = $originalImage.getHeight_0();
            {
                my $i = 0;
                loop (; ($i < $height); JR.inc('INT', $i, 1)) {
                $originalImageData.getPixels_5(0, $i, $width, $originalPixelArray, (JR.i32($i * $width)));
            }
            }
            {
                my $index = $halfWidthDelta;
                loop (; ($index < $width); JR.inc('INT', $index, 1)) {
                {
                    my $index2 = $halfHeightDelta;
                    loop (; ($index2 < $height); JR.inc('INT', $index2, 1)) {
                    $newPixelArray[JR.i32($index + (JR.i32($index2 * $width)))] = $originalPixelArray[JR.i32((JR.i32($index - $halfWidthDelta)) + (JR.i32((JR.i32($index2 - $halfHeightDelta)) * $width)))];
                }
                }
            }
            }
            ($originalImmutableImage.getImage_0()).getImageData_0().setPixels_5(0, 0, $image.getWidth_0(), $newPixelArray, 0);
            return $image;
        }
    }
}


JR.register('org::allbinary::media::image::ImageCopyUtil', org::allbinary::media::image::ImageCopyUtil);

