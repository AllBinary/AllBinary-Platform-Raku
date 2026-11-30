# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::platform::graphics::PlatformBitmapBase;
my $jci_OpenGLBitmap;

class org::allbinary::graphics::OpenGLBitmap is org::allbinary::platform::graphics::PlatformBitmapBase {
    has $.jf_image is rw = Any;

    submethod TWEAK() { $jci_OpenGLBitmap or org::allbinary::graphics::OpenGLBitmap.jclinit; }

    method jclinit() {
        return if $jci_OpenGLBitmap;
        $jci_OpenGLBitmap = True;
        org::allbinary::platform::graphics::PlatformBitmapBase.jclinit;
    }

    method initFields_OpenGLBitmap() {
        self;
    }
    method jinit_OpenGLBitmap_1($bitmap is copy) {
        self.jinit_PlatformBitmapBase_0();
        self.initFields_OpenGLBitmap();
        $!jf_image = $bitmap;
        self;
    }
    method getImage_0() {
        return $!jf_image;
    }
    method getDepth_0() {
        if ($!jf_image.isMutable_0()) {
            my $mutableImage = $!jf_image;
            return $mutableImage.getDepth_0();
        } else {
            my $immutableImage = $!jf_image;
            return $immutableImage.getDepth_0();
        }
    }
    method getPixels_7($pixels is copy, $offset is copy, $stride is copy, $x is copy, $y is copy, $width is copy, $height is copy) {
        if ($!jf_image.isMutable_0()) {
            my $mutableImage = $!jf_image;
            $mutableImage.getRGB_7($pixels, $offset, $stride, $x, $y, $width, $height);
        } else {
            my $immutableImage = $!jf_image;
            $immutableImage.getRGB_7($pixels, $offset, $stride, $x, $y, $width, $height);
        }
    }
    method setPixels_7($pixels is copy, $offset is copy, $stride is copy, $x is copy, $y is copy, $width is copy, $height is copy) {
        $!jf_image.setRGB2_7($pixels, $offset, $height, $x, $y, $width, $height);
    }
    method getWidth_0() {
        return $!jf_image.getWidth_0();
    }
    method getHeight_0() {
        return $!jf_image.getHeight_0();
    }
    method recycle_0() {
        JR.c('org::allbinary::DisposalUtil').getInstance_0().disposeImage_1($!jf_image);
    }
}


JR.register('org::allbinary::graphics::OpenGLBitmap', org::allbinary::graphics::OpenGLBitmap);

