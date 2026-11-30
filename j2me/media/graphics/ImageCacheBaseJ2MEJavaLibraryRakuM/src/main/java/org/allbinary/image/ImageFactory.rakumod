# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageFactory;
my $jsf_ImageFactory__instance = Any;

class org::allbinary::image::ImageFactory is java::lang::Object {

    submethod TWEAK() { $jci_ImageFactory or org::allbinary::image::ImageFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageFactory;
        $jci_ImageFactory = True;
        $jsf_ImageFactory__instance = JR.c('org::allbinary::image::ImageFactory').new.jinit_ImageFactory_0();
    }
    method jsget_instance() is rw { $jci_ImageFactory or org::allbinary::image::ImageFactory.jclinit; $jsf_ImageFactory__instance }

    method initFields_ImageFactory() {
        self;
    }

    method jinit_ImageFactory_0() {
        self.jinit_Object_0();
        self.initFields_ImageFactory();
        self;
    }
    method getInstance_0() {
        $jci_ImageFactory or org::allbinary::image::ImageFactory.jclinit;
        return $jsf_ImageFactory__instance;
    }
    method createImageUrl_1($url is copy) {
        return JR.c('javax::microedition::lcdui::Image').createImage_1($url);
    }
    method createImage_3($caller is copy, $width is copy, $height is copy) {
        return JR.c('org::allbinary::MIDPUtil').getInstance_0().createImageWH_2($width, $height);
    }
    method createImageFromInputStream_2($key is copy, $inputStream is copy) {
        my $image = JR.c('org::allbinary::MIDPUtil').getInstance_0().createImageFromInputStream_1($inputStream);
        return $image;
    }
    method createImageFromInputStream_1($inputStream is copy) {
        return JR.c('org::allbinary::MIDPUtil').getInstance_0().createImageFromInputStream_1($inputStream);
    }
}


JR.register('org::allbinary::image::ImageFactory', org::allbinary::image::ImageFactory);

