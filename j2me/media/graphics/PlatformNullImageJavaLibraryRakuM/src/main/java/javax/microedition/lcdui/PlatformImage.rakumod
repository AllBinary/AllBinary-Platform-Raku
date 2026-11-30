# Generated Code Do Not Modify
# package javax.microedition.lcdui
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformImage;

class javax::microedition::lcdui::PlatformImage is java::lang::Object {

    submethod TWEAK() { $jci_PlatformImage or javax::microedition::lcdui::PlatformImage.jclinit; }

    method jclinit() {
        return if $jci_PlatformImage;
        $jci_PlatformImage = True;
    }

    method initFields_PlatformImage() {
        self;
    }

    method jinit_PlatformImage_0() {
        self.jinit_Object_0();
        self.initFields_PlatformImage();
        self;
    }
    method getImage_1($graphicsSurface2 is copy) {
        return JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
    }
    method getSurfaceWidth_2($graphicsSurface2 is copy, $width is copy) {
        return $width;
    }
    method getSurfaceHeight_2($graphicsSurface2 is copy, $height is copy) {
        return $height;
    }
    method getWidth_2($image is copy, $width is copy) {
        return $width;
    }
    method getHeight_2($image is copy, $height is copy) {
        return $height;
    }
    method getGraphics_4($graphicsSurface is copy, $width is copy, $height is copy, $image is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method drawImage_6($image is copy, $x is copy, $y is copy, $anchor is copy, $g2 is copy, $g is copy) {
    }
    method drawRegion_10($image is copy, $x_src is copy, $y_src is copy, $width is copy, $height is copy, $transform is copy, $x_dst is copy, $y_dst is copy, $anchor is copy, $g is copy) {
    }
    method getRGB_8($argb is copy, $offset is copy, $scanlength is copy, $x is copy, $y is copy, $width is copy, $height is copy, $image is copy) {
    }
    method setRGB_8($argb is copy, $offset is copy, $scanlength is copy, $x is copy, $y is copy, $width is copy, $height is copy, $image is copy) {
    }
    method getData_1($image is copy) {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
    }
}


JR.register('javax::microedition::lcdui::PlatformImage', javax::microedition::lcdui::PlatformImage);

