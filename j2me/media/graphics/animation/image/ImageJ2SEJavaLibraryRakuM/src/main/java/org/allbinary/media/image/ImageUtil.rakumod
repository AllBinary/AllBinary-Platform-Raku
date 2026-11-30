# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageUtil;
my $jsf_ImageUtil__instance = Any;

class org::allbinary::media::image::ImageUtil is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_IIOIMAGE_POOL_NAME is rw = Any;
    has $.jf_CREATE_BUFFERED_IMAGE is rw = Any;

    submethod TWEAK() { $jci_ImageUtil or org::allbinary::media::image::ImageUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageUtil;
        $jci_ImageUtil = True;
        $jsf_ImageUtil__instance = JR.c('org::allbinary::media::image::ImageUtil').new.jinit_ImageUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageUtil or org::allbinary::media::image::ImageUtil.jclinit; $jsf_ImageUtil__instance }

    method initFields_ImageUtil() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_IIOIMAGE_POOL_NAME = 'IIOIMAGE_POOL_NAME';
        $!jf_CREATE_BUFFERED_IMAGE = 'createBufferedImage';
        self;
    }
    method getInstance_0() {
        $jci_ImageUtil or org::allbinary::media::image::ImageUtil.jclinit;
        return $jsf_ImageUtil__instance;
    }
    method jinit_ImageUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageUtil();
        self;
    }
    method getDefaultConfiguration_0() {
        my $ge = JR.c('java::awt::GraphicsEnvironment').getLocalGraphicsEnvironment_0();
        my $gd = $ge.getDefaultScreenDevice_0();
        return $gd.getDefaultConfiguration_0();
    }
    method create_2($width is copy, $height is copy) {
        my $graphicsConfiguration = self.getDefaultConfiguration_0();
        return $graphicsConfiguration.createCompatibleImage_3($width, $height, JR.c('java::awt::Transparency').jsget_TRANSLUCENT);
    }
    method createBufferedImageForResize_3($bufferedImageArray is copy, $percent is copy, $scale is copy) {
        my $size = $bufferedImageArray.elems;
        my $scaledBufferedImageArray = JR.newArray($size, Any);
        my $bufferedImage = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $bufferedImage = $bufferedImageArray[$index];
            my $newWidth = (JR.idiv(JR.i32($bufferedImage.getWidth_0() * $percent), 100));
            my $newHeight = (JR.idiv(JR.i32($bufferedImage.getHeight_0() * $percent), 100));
            $scaledBufferedImageArray[$index] = self.createBufferedImage_4($bufferedImage, $newWidth, $newHeight, $scale);
        }
        }
        return $scaledBufferedImageArray;
    }
    method createBufferedImage2_3($bufferedImageArray is copy, $percent is copy, $scale is copy) {
        my $size = $bufferedImageArray.elems;
        my $scaledBufferedImageArray = JR.newArray($size, Any);
        my $bufferedImage = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $bufferedImage = $bufferedImageArray[$index];
            my $newWidth = JR.d2i((JR.f32(JR.f32($bufferedImage.getWidth_0()) * $percent)));
            my $newHeight = JR.d2i((JR.f32(JR.f32($bufferedImage.getHeight_0()) * $percent)));
            $scaledBufferedImageArray[$index] = self.createBufferedImage_4($bufferedImage, $newWidth, $newHeight, $scale);
        }
        }
        return $scaledBufferedImageArray;
    }
    method createBufferedImage3_4($bufferedImageArray is copy, $width is copy, $height is copy, $scale is copy) {
        my $size = $bufferedImageArray.elems;
        my $scaledBufferedImageArray = JR.newArray($size, Any);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $scaledBufferedImageArray[$index] = self.createBufferedImage_4($bufferedImageArray[$index], $width, $height, $scale);
        }
        }
        return $scaledBufferedImageArray;
    }
    method createBufferedImageForSave_3($bufferedImage is copy, $newWidth is copy, $newHeight is copy) {
        return self.createBufferedImage_4($bufferedImage, $newWidth, $newHeight, True);
    }
    method createBufferedImage_4($bufferedImage is copy, $newWidth is copy, $newHeight is copy, $scale is copy) {
        return self.createBufferedImageAllowTranslate_5($bufferedImage, $newWidth, $newHeight, $scale, False);
    }
    method createBufferedImageAllowTranslate_5($bufferedImage is copy, $newWidth is copy, $newHeight is copy, $scale is copy, $allowTranslate is copy) {
        my $width = JR.d($bufferedImage.getWidth_0());
        my $height = JR.d($bufferedImage.getHeight_0());
        my $d_newWidth = JR.d($newWidth);
        my $d_newHeight = JR.d($newHeight);
        my $widthRatio = JR.ddiv($d_newWidth, $width);
        my $heightRatio = JR.ddiv($d_newHeight, $height);
        my $ratioX = 1.0e0;
        my $ratioY = 1.0e0;
        if ($scale) {
            $ratioX = $widthRatio;
            $ratioY = $heightRatio;
        }
        my $affineTransform = JR.c('java::awt::geom::AffineTransform').getScaleInstance_2($ratioX, $ratioY);
        if (((!$scale) && $allowTranslate)) {
            my $dx = JR.ddiv(((JR.d($newWidth) - $width)), 2.0e0);
            my $dy = JR.ddiv(((JR.d($newHeight) - $height)), 2.0e0);
            $affineTransform.translate_2($dx, $dy);
        }
        my $newBufferedImage = JR.c('java::awt::image::BufferedImage').new.jinit_BufferedImage_3($newWidth, $newHeight, JR.c('java::awt::image::BufferedImage').jsget_TYPE_INT_ARGB_PRE);
        my $graphics = $newBufferedImage.createGraphics_0();
        $graphics.drawRenderedImage_2($bufferedImage, $affineTransform);
        return $newBufferedImage;
    }
    method createBufferedImageWithLargerCanvas_3($bufferedImage is copy, $newWidth is copy, $newHeight is copy) {
        my $width = JR.d($bufferedImage.getWidth_0());
        my $height = JR.d($bufferedImage.getHeight_0());
        my $d_newWidth = JR.d($newWidth);
        my $d_newHeight = JR.d($newHeight);
        my $widthRatio = JR.ddiv($d_newWidth, $width);
        my $heightRatio = JR.ddiv($d_newHeight, $height);
        my $dx2 = JR.d2i(((JR.d($newWidth) - $width)));
        my $dy2 = JR.d2i(((JR.d($newHeight) - $height)));
        my $dx = JR.idiv($dx2, 2);
        my $dy = JR.idiv($dy2, 2);
        my $dx4 = JR.idiv($dx2, 4);
        my $dy4 = JR.idiv($dy2, 4);
        my $newBufferedImage = JR.c('java::awt::image::BufferedImage').new.jinit_BufferedImage_3($newWidth, $newHeight, JR.c('java::awt::image::BufferedImage').jsget_TYPE_INT_ARGB_PRE);
        my $graphics = $newBufferedImage.createGraphics_0();
        $graphics.drawImage_4($bufferedImage, $dx4, $dy4, Any);
        return $newBufferedImage;
    }
    method convertToBufferedImage_1($toolkitImage is copy) {
        if ((!($toolkitImage).defined)) {
            return Any;
        }
        my $bufferedImage = JR.c('java::awt::image::BufferedImage').new.jinit_BufferedImage_3($toolkitImage.getWidth_1(Any), $toolkitImage.getHeight_1(Any), JR.c('java::awt::image::BufferedImage').jsget_TYPE_INT_ARGB);
        my $g2d = $bufferedImage.createGraphics_0();
        $g2d.drawImage_4($toolkitImage, 0, 0, Any);
        $g2d.dispose_0();
        return $bufferedImage;
    }
    method getBufferedImage_1($image is copy) {
        my $bufferedImage = Any;
        if ($image.isMutable_0()) {
            my $j2seImage = $image;
            $bufferedImage = $j2seImage.getImage_0();
        } else {
            my $j2seImage = $image;
            $bufferedImage = $j2seImage.getImage_0();
        }
        return $bufferedImage;
    }
    method toString_1($bufferedImage is copy) {
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(' BufferedImage -');
        $stringBuffer.append_1($commonLabels.jf_WIDTH_LABEL);
        $stringBuffer.appendint_1($bufferedImage.getWidth_0());
        $stringBuffer.append_1($commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1($bufferedImage.getHeight_0());
        $stringBuffer.append_1(' Type: ');
        $stringBuffer.appendint_1($bufferedImage.getType_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::image::ImageUtil', org::allbinary::media::image::ImageUtil);

