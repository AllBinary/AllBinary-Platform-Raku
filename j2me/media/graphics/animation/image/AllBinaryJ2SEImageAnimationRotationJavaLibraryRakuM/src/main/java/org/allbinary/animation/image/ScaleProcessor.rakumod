# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ScaleBaseProcessor;
my $jci_ScaleProcessor;
my $jsf_ScaleProcessor__instanceC = Any;

class org::allbinary::animation::image::ScaleProcessor is org::allbinary::animation::image::ScaleBaseProcessor {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageScaleUtil is rw = Any;

    submethod TWEAK() { $jci_ScaleProcessor or org::allbinary::animation::image::ScaleProcessor.jclinit; }

    method jclinit() {
        return if $jci_ScaleProcessor;
        $jci_ScaleProcessor = True;
        org::allbinary::animation::image::ScaleBaseProcessor.jclinit;
        $jsf_ScaleProcessor__instanceC = JR.c('org::allbinary::animation::image::ScaleProcessor').new.jinit_ScaleProcessor_0();
    }
    method jsget_instanceC() is rw { $jci_ScaleProcessor or org::allbinary::animation::image::ScaleProcessor.jclinit; $jsf_ScaleProcessor__instanceC }

    method initFields_ScaleProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageScaleUtil = JR.c('org::allbinary::media::image::ImageScaleUtil').getInstance_0();
        self;
    }

    method jinit_ScaleProcessor_0() {
        self.jinit_ScaleBaseProcessor_0();
        self.initFields_ScaleProcessor();
        self;
    }
    method getInstance_0() {
        $jci_ScaleProcessor or org::allbinary::animation::image::ScaleProcessor.jclinit;
        return $jsf_ScaleProcessor__instanceC;
    }
    method update_8($originalImage is copy, $originalImageArray is copy, $ximageToShowArray is copy, $unused is copy, $scaleX is copy, $scaleY is copy, $maxScaleX is copy, $maxScaleY is copy) {
        {
            $!jf_imageScaleUtil.scale2_8($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY);
            CATCH { default {
                my $jcaughtN72483 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72483, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72483;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN72483);
                }
            } }
        }
    }
}


JR.register('org::allbinary::animation::image::ScaleProcessor', org::allbinary::animation::image::ScaleProcessor);

