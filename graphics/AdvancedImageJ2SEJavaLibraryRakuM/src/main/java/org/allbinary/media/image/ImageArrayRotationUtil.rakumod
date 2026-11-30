# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageArrayRotationUtil;
my $jsf_ImageArrayRotationUtil__instance = Any;

class org::allbinary::media::image::ImageArrayRotationUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_TOTAL_ANGLE is rw = Any;

    submethod TWEAK() { $jci_ImageArrayRotationUtil or org::allbinary::media::image::ImageArrayRotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayRotationUtil;
        $jci_ImageArrayRotationUtil = True;
        $jsf_ImageArrayRotationUtil__instance = JR.c('org::allbinary::media::image::ImageArrayRotationUtil').new.jinit_ImageArrayRotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageArrayRotationUtil or org::allbinary::media::image::ImageArrayRotationUtil.jclinit; $jsf_ImageArrayRotationUtil__instance }

    method initFields_ImageArrayRotationUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_TOTAL_ANGLE = 'totalAngle: ';
        self;
    }

    method jinit_ImageArrayRotationUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageArrayRotationUtil();
        self;
    }
    method getInstance_0() {
        $jci_ImageArrayRotationUtil or org::allbinary::media::image::ImageArrayRotationUtil.jclinit;
        return $jsf_ImageArrayRotationUtil__instance;
    }
    method process_3($imageProcessorInput is copy, $input is copy, $visitor is copy) {
        my $totalAngle = Any;
        if ((JR.same($input, $!jf_commonStrings.jf_UP))) {
            $totalAngle = JR.c('java::lang::Integer').valueOf_1(JR.i32(-90));
        } elsif ((JR.same($input, $!jf_commonStrings.jf_DOWN))) {
            $totalAngle = JR.c('java::lang::Integer').valueOf_1(90);
        } else {
            $totalAngle = JR.c('java::lang::Integer').valueOf_1($input);
        }
        my $generatedBufferedImage = Any;
        my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
        {
            my $index = 0;
            loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
            $!jf_logUtil.putF_3((JR.s($!jf_TOTAL_ANGLE) ~ JR.str($totalAngle)), self, $!jf_commonStrings.jf_RUN);
            $generatedBufferedImage = JR.c('org::allbinary::media::image::ImageJ2SERotationUtil').getInstance_0().getRotatedImage_2($bufferedImageArray[$index], $totalAngle.intValue_0());
            $visitor.visit_3($generatedBufferedImage, $input, $index);
        }
        }
    }
}


JR.register('org::allbinary::media::image::ImageArrayRotationUtil', org::allbinary::media::image::ImageArrayRotationUtil);

