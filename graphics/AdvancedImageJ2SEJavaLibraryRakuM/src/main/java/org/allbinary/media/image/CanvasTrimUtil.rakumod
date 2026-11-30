# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_CanvasTrimUtil;
my $jsf_CanvasTrimUtil__instance = Any;

class org::allbinary::media::image::CanvasTrimUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_stringUtil is rw = Any;

    submethod TWEAK() { $jci_CanvasTrimUtil or org::allbinary::media::image::CanvasTrimUtil.jclinit; }

    method jclinit() {
        return if $jci_CanvasTrimUtil;
        $jci_CanvasTrimUtil = True;
        $jsf_CanvasTrimUtil__instance = JR.c('org::allbinary::media::image::CanvasTrimUtil').new.jinit_CanvasTrimUtil_0();
    }
    method jsget_instance() is rw { $jci_CanvasTrimUtil or org::allbinary::media::image::CanvasTrimUtil.jclinit; $jsf_CanvasTrimUtil__instance }

    method initFields_CanvasTrimUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        self;
    }

    method jinit_CanvasTrimUtil_0() {
        self.jinit_Object_0();
        self.initFields_CanvasTrimUtil();
        self;
    }
    method getInstance_0() {
        $jci_CanvasTrimUtil or org::allbinary::media::image::CanvasTrimUtil.jclinit;
        return $jsf_CanvasTrimUtil__instance;
    }
    method process_6($imageProcessorInput is copy, $cutCanvasFromLeftReduction is copy, $cutCanvasFromTopReduction is copy, $cutCanvasFromRightReduction is copy, $cutCanvasFromBottomReduction is copy, $visitor is copy) {
        my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
        my $subBufferedImageArray = JR.newArray($bufferedImageArray.elems, Any);
        my $size = $bufferedImageArray.elems;
        my $bufferedImage = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $bufferedImage = $bufferedImageArray[$index];
            $subBufferedImageArray[$index] = $bufferedImage.getSubimage_4($cutCanvasFromLeftReduction, $cutCanvasFromTopReduction, JR.arith('MINUS', JR.arith('MINUS', $bufferedImage.getWidth_0(), $cutCanvasFromLeftReduction), $cutCanvasFromRightReduction), JR.arith('MINUS', JR.arith('MINUS', $bufferedImage.getHeight_0(), $cutCanvasFromTopReduction), $cutCanvasFromBottomReduction));
            $visitor.visit_3($subBufferedImageArray[$index], $!jf_stringUtil.jf_EMPTY_STRING, $index);
        }
        }
    }
}


JR.register('org::allbinary::media::image::CanvasTrimUtil', org::allbinary::media::image::CanvasTrimUtil);

