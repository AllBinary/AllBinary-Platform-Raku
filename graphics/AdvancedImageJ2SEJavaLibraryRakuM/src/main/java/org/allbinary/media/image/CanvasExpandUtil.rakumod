# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_CanvasExpandUtil;
my $jsf_CanvasExpandUtil__instance = Any;

class org::allbinary::media::image::CanvasExpandUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_stringUtil is rw = Any;

    submethod TWEAK() { $jci_CanvasExpandUtil or org::allbinary::media::image::CanvasExpandUtil.jclinit; }

    method jclinit() {
        return if $jci_CanvasExpandUtil;
        $jci_CanvasExpandUtil = True;
        $jsf_CanvasExpandUtil__instance = JR.c('org::allbinary::media::image::CanvasExpandUtil').new.jinit_CanvasExpandUtil_0();
    }
    method jsget_instance() is rw { $jci_CanvasExpandUtil or org::allbinary::media::image::CanvasExpandUtil.jclinit; $jsf_CanvasExpandUtil__instance }

    method initFields_CanvasExpandUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        self;
    }

    method jinit_CanvasExpandUtil_0() {
        self.jinit_Object_0();
        self.initFields_CanvasExpandUtil();
        self;
    }
    method getInstance_0() {
        $jci_CanvasExpandUtil or org::allbinary::media::image::CanvasExpandUtil.jclinit;
        return $jsf_CanvasExpandUtil__instance;
    }
    method process_4($imageProcessorInput is copy, $increaseX is copy, $increaseY is copy, $visitor is copy) {
        my $imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
        my $subBufferedImageArray = JR.newArray($bufferedImageArray.elems, Any);
        my $size = $bufferedImageArray.elems;
        my $bufferedImage = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $bufferedImage = $bufferedImageArray[$index];
            $subBufferedImageArray[$index] = $imageUtil.createBufferedImage_4($bufferedImage, JR.i32($bufferedImage.getWidth_0() + $increaseX), JR.i32($bufferedImage.getHeight_0() + $increaseY), False);
            $visitor.visit_3($subBufferedImageArray[$index], $!jf_stringUtil.jf_EMPTY_STRING, $index);
        }
        }
    }
}


JR.register('org::allbinary::media::image::CanvasExpandUtil', org::allbinary::media::image::CanvasExpandUtil);

