# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
need org::eclipse::swt::events::PaintListener;
my $jci_ImageUtil;
my $jsf_ImageUtil__instance = Any;
my $jci_ImageUtil_ImageUtil_Anon_drawTransformedImage_1;

class org::allbinary::media::image::ImageUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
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
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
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
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            CATCH { default {
                my $jcaughtN95247 = JR.caught($_);
                if (JR.instanceOf($jcaughtN95247, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN95247;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN95247);
                }
            } }
        }
        self;
    }
    method create_2($width is copy, $height is copy) {
        my $display = JR.c('org::microemu::app::BareMain').jsget_shell.getDisplay_0();
        return JR.c('org::eclipse::swt::graphics::Image').new.jinit_Image_3($display, $width, $height);
    }
    method createBufferedImage_3($bufferedImageArray is copy, $percent is copy, $scale is copy) {
        my $size = $bufferedImageArray.elems;
        my $scaledBufferedImageArray = JR.newArray($size, Any);
        my $bufferedImage = Any;
        my $imageData = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $bufferedImage = $bufferedImageArray[$index];
            $imageData = $bufferedImage.getImageData_0();
            my $newWidth = (JR.idiv(JR.i32($imageData.jf_width * $percent), 100));
            my $newHeight = (JR.idiv(JR.i32($imageData.jf_height * $percent), 100));
            $scaledBufferedImageArray[$index] = self.createBufferedImage5_4($bufferedImage, $newWidth, $newHeight, $scale);
        }
        }
        return $scaledBufferedImageArray;
    }
    method createBufferedImage2_3($bufferedImageArray is copy, $percent is copy, $scale is copy) {
        my $size = $bufferedImageArray.elems;
        my $scaledBufferedImageArray = JR.newArray($size, Any);
        my $bufferedImage = Any;
        my $imageData = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $bufferedImage = $bufferedImageArray[$index];
            $imageData = $bufferedImage.getImageData_0();
            my $newWidth = JR.d2i((JR.f32(JR.f32($imageData.jf_width) * $percent)));
            my $newHeight = JR.d2i((JR.f32(JR.f32($imageData.jf_height) * $percent)));
            $scaledBufferedImageArray[$index] = self.createBufferedImage5_4($bufferedImage, $newWidth, $newHeight, $scale);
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
            $scaledBufferedImageArray[$index] = self.createBufferedImage5_4($bufferedImageArray[$index], $width, $height, $scale);
        }
        }
        return $scaledBufferedImageArray;
    }
    method createBufferedImage4_3($bufferedImage is copy, $newWidth is copy, $newHeight is copy) {
        return self.createBufferedImage5_4($bufferedImage, $newWidth, $newHeight, True);
    }
    method createBufferedImage5_4($bufferedImage is copy, $newWidth is copy, $newHeight is copy, $scale is copy) {
        return self.createBufferedImage6_5($bufferedImage, $newWidth, $newHeight, $scale, False);
    }
    method createBufferedImage6_5($bufferedImage is copy, $newWidth is copy, $newHeight is copy, $scale is copy, $allowTranslate is copy) {
        my $imageData = $bufferedImage.getImageData_0();
        my $width = JR.f32($imageData.jf_width);
        my $height = JR.f32($imageData.jf_height);
        my $d_newWidth = JR.f32($newWidth);
        my $d_newHeight = JR.f32($newHeight);
        my $widthRatio = JR.f32(JR.ddiv($d_newWidth, $width));
        my $heightRatio = JR.f32(JR.ddiv($d_newHeight, $height));
        my $ratioX = JR.f32(1.0e0);
        my $ratioY = JR.f32(1.0e0);
        if ($scale) {
            $ratioX = $widthRatio;
            $ratioY = $heightRatio;
        }
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().appendfloat_1($width).append_1($!jf_commonSeps.jf_FORWARD_SLASH).appendfloat_1($height).append_1($!jf_commonSeps.jf_COLON).appendint_1($newWidth).append_1($!jf_commonSeps.jf_FORWARD_SLASH).appendint_1($newHeight).append_1($!jf_commonSeps.jf_COLON).appendfloat_1($widthRatio).append_1($!jf_commonSeps.jf_FORWARD_SLASH).appendfloat_1($heightRatio).toString_0(), self, $!jf_CREATE_BUFFERED_IMAGE);
        my $dx = 0.0e0;
        my $dy = 0.0e0;
        if (((!$scale) && $allowTranslate)) {
            $dx = JR.f32(JR.ddiv((JR.f32(JR.f32($newWidth) - $width)), 2.0e0));
            $dy = JR.f32(JR.ddiv((JR.f32(JR.f32($newHeight) - $height)), 2.0e0));
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Translate dx: ').appendfloat_1($dx).append_1(' dy: ').appendfloat_1($dy).toString_0(), self, $!jf_CREATE_BUFFERED_IMAGE);
        }
        my $newBufferedImage = JR.c('org::eclipse::swt::graphics::Image').new.jinit_Image_3(JR.c('org::microemu::app::BareMain').jsget_shell.getDisplay_0(), $newWidth, $newHeight);
        my $gc = JR.c('org::eclipse::swt::graphics::GC').new.jinit_GC_1($newBufferedImage);
        my $affineTransform = JR.c('org::eclipse::swt::graphics::Transform').new.jinit_Transform_1($gc.getDevice_0());
        $affineTransform.scale_2($ratioX, $ratioY);
        $affineTransform.translate_2($dx, $dy);
        $gc.setTransform_1($affineTransform);
        $gc.setAntialias_1(JR.c('org::eclipse::swt::SWT').jsget_ON);
        $gc.setInterpolation_1(JR.c('org::eclipse::swt::SWT').jsget_HIGH);
        $gc.drawImage_9($bufferedImage, 0, 0, $bufferedImage.getBounds_0().jf_width, $bufferedImage.getBounds_0().jf_height, 0, 0, $newWidth, $newHeight);
        $gc.dispose_0();
        return $newBufferedImage;
    }
    method drawTransformedImage_6($image is copy, $parent is copy, $dx is copy, $dy is copy, $width is copy, $height is copy) {
        my $imageCanvas = JR.c('org::eclipse::swt::widgets::Canvas').new.jinit_Canvas_2($parent, JR.c('org::eclipse::swt::SWT').jsget_NONE);
        $imageCanvas.addPaintListener_1(JR.c('org::allbinary::media::image::ImageUtil_ImageUtil_Anon_drawTransformedImage_1').new.jinit_ImageUtil_ImageUtil_Anon_drawTransformedImage_1_5($dx, $dy, $image, $width, $height));
        return $imageCanvas;
    }
    method toString_1($bufferedImage is copy) {
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $imageData = $bufferedImage.getImageData_0();
        $stringBuffer.append_1(' org.eclipse.swt.graphics.Image: ');
        $stringBuffer.append_1($commonLabels.jf_WIDTH_LABEL);
        $stringBuffer.appendint_1($imageData.jf_width);
        $stringBuffer.append_1($commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1($imageData.jf_height);
        $stringBuffer.append_1(' Type: ');
        $stringBuffer.appendint_1($imageData.jf_type);
        return $stringBuffer.toString_0();
    }
}

class org::allbinary::media::image::ImageUtil_ImageUtil_Anon_drawTransformedImage_1 is java::lang::Object does org::eclipse::swt::events::PaintListener {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_image is rw = Any;
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_ImageUtil_ImageUtil_Anon_drawTransformedImage_1 or org::allbinary::media::image::ImageUtil_ImageUtil_Anon_drawTransformedImage_1.jclinit; }

    method jclinit() {
        return if $jci_ImageUtil_ImageUtil_Anon_drawTransformedImage_1;
        $jci_ImageUtil_ImageUtil_Anon_drawTransformedImage_1 = True;
    }

    method initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1() {
        self;
    }
        method jinit_ImageUtil_ImageUtil_Anon_drawTransformedImage_1_5($dx is copy, $dy is copy, $image is copy, $width is copy, $height is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1();
            $!jf_dx = $dx;
            $!jf_dy = $dy;
            $!jf_image = $image;
            $!jf_width = $width;
            $!jf_height = $height;
            self;
        }
        method paintControl_1($event is copy) {
            my $gc = $event.jf_gc;
            my $affineTransform = JR.c('org::eclipse::swt::graphics::Transform').new.jinit_Transform_1($gc.getDevice_0());
            $affineTransform.translate_2($!jf_dx, $!jf_dy);
            $gc.setAntialias_1(JR.c('org::eclipse::swt::SWT').jsget_ON);
            $gc.setInterpolation_1(JR.c('org::eclipse::swt::SWT').jsget_HIGH);
            $gc.drawImage_9($!jf_image, 0, 0, $!jf_image.getBounds_0().jf_width, $!jf_image.getBounds_0().jf_height, 0, 0, $!jf_width, $!jf_height);
        }
}


JR.register('org::allbinary::media::image::ImageUtil', org::allbinary::media::image::ImageUtil);
JR.register('org::allbinary::media::image::ImageUtil_ImageUtil_Anon_drawTransformedImage_1', org::allbinary::media::image::ImageUtil_ImageUtil_Anon_drawTransformedImage_1);

