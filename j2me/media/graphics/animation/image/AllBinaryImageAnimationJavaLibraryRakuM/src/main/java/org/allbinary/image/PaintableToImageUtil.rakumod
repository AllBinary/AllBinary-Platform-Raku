# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaintableToImageUtil;
my $jsf_PaintableToImageUtil__instance = Any;

class org::allbinary::image::PaintableToImageUtil is java::lang::Object {

    submethod TWEAK() { $jci_PaintableToImageUtil or org::allbinary::image::PaintableToImageUtil.jclinit; }

    method jclinit() {
        return if $jci_PaintableToImageUtil;
        $jci_PaintableToImageUtil = True;
        $jsf_PaintableToImageUtil__instance = JR.c('org::allbinary::image::PaintableToImageUtil').new.jinit_PaintableToImageUtil_0();
    }
    method jsget_instance() is rw { $jci_PaintableToImageUtil or org::allbinary::image::PaintableToImageUtil.jclinit; $jsf_PaintableToImageUtil__instance }

    method initFields_PaintableToImageUtil() {
        self;
    }

    method jinit_PaintableToImageUtil_0() {
        self.jinit_Object_0();
        self.initFields_PaintableToImageUtil();
        self;
    }
    method getImage_3($paintableInterface is copy, $width is copy, $height is copy) {
        $jci_PaintableToImageUtil or org::allbinary::image::PaintableToImageUtil.jclinit;
        my $image = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().get_3(JR.getClass($jsf_PaintableToImageUtil__instance).getName_0(), $width, $height);
        my $graphics = $image.getGraphics_0();
        $paintableInterface.paint_1($graphics);
        return $image;
    }
}


JR.register('org::allbinary::image::PaintableToImageUtil', org::allbinary::image::PaintableToImageUtil);

