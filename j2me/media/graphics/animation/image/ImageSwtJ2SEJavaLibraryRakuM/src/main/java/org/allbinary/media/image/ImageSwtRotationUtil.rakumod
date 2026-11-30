# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageSwtRotationUtil;
my $jsf_ImageSwtRotationUtil__instance = Any;

class org::allbinary::media::image::ImageSwtRotationUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageUtil is rw = Any;
    has $.jf_gameFeatureFactory is rw = Any;
    has $.jf_features is rw = Any;
    has $.jf_NO_COPY is rw = Any;

    submethod TWEAK() { $jci_ImageSwtRotationUtil or org::allbinary::media::image::ImageSwtRotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageSwtRotationUtil;
        $jci_ImageSwtRotationUtil = True;
        $jsf_ImageSwtRotationUtil__instance = JR.c('org::allbinary::media::image::ImageSwtRotationUtil').new.jinit_ImageSwtRotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageSwtRotationUtil or org::allbinary::media::image::ImageSwtRotationUtil.jclinit; $jsf_ImageSwtRotationUtil__instance }

    method initFields_ImageSwtRotationUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        $!jf_gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
        $!jf_features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        $!jf_NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored';
        self;
    }
    method getInstance_0() {
        $jci_ImageSwtRotationUtil or org::allbinary::media::image::ImageSwtRotationUtil.jclinit;
        return $jsf_ImageSwtRotationUtil__instance;
    }
    method jinit_ImageSwtRotationUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageSwtRotationUtil();
        self;
    }
    method getRotatedImage_2($bufferedImage is copy, $totalAngle is copy) {
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.putF_3($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            return $bufferedImage;
        }
        return $bufferedImage;
    }
    method getRotatedImage2_4($bufferedImage is copy, $newBufferedImage is copy, $gc is copy, $angle is copy) {
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.putF_3($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            return $bufferedImage;
        }
        return $bufferedImage;
    }
    method rotateImage_4($originalSwtImage is copy, $newSwtImage is copy, $gc is copy, $totalAngle is copy) {
        return self.getRotatedImage2_4($originalSwtImage, $newSwtImage, $gc, $totalAngle);
    }
    method getRotatedImageSWT_4($bufferedImage is copy, $newSwtImage is copy, $gc is copy, $totalAngle is copy) {
        return self.getRotatedImage2_4($bufferedImage, $newSwtImage, $gc, $totalAngle);
    }
    method getRotatedImages_3($bufferedImage is copy, $numberOfFrames is copy, $totalAngle is copy) {
        my $bufferedImageArray = JR.newArray($numberOfFrames, Any);
        my $angle = 0;
        my $size = $bufferedImageArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $angle = JR.i32((JR.idiv($totalAngle, $size)) * $index);
            $bufferedImageArray[$index] = self.getRotatedImage_2($bufferedImage, $angle);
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
        my $imageData = $firstBufferedImage.getImageData_0();
        my $bufferedImage = $!jf_imageUtil.create_2(JR.i32($imageData.jf_width * $columns), JR.i32($imageData.jf_height * $rows));
        my $gc = JR.c('org::eclipse::swt::graphics::GC').new.jinit_GC_1($bufferedImage);
        $gc.setAntialias_1(JR.c('org::eclipse::swt::SWT').jsget_ON);
        $gc.setInterpolation_1(JR.c('org::eclipse::swt::SWT').jsget_HIGH);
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
            $imageData = $nextBufferedImage.getImageData_0();
            $gc.drawImage_9($bufferedImage, 0, 0, $bufferedImage.getBounds_0().jf_width, $bufferedImage.getBounds_0().jf_height, JR.i32($imageData.jf_width * $columnIndex), JR.i32($imageData.jf_height * $rowIndex), $imageData.jf_width, $imageData.jf_height);
            JR.inc('INT', $columnIndex, 1);
        }
        }
        $gc.dispose_0();
        return $bufferedImage;
    }
}


JR.register('org::allbinary::media::image::ImageSwtRotationUtil', org::allbinary::media::image::ImageSwtRotationUtil);

