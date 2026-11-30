# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCompleteUtil;
my $jsf_ImageCompleteUtil__instance = Any;

class org::allbinary::media::image::ImageCompleteUtil is java::lang::Object {
    has $.jf_ISREADY is rw = Any;
    has $.jf_COMPLETE is rw = Any;

    submethod TWEAK() { $jci_ImageCompleteUtil or org::allbinary::media::image::ImageCompleteUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageCompleteUtil;
        $jci_ImageCompleteUtil = True;
        $jsf_ImageCompleteUtil__instance = JR.c('org::allbinary::media::image::ImageCompleteUtil').new.jinit_ImageCompleteUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageCompleteUtil or org::allbinary::media::image::ImageCompleteUtil.jclinit; $jsf_ImageCompleteUtil__instance }

    method initFields_ImageCompleteUtil() {
        $!jf_ISREADY = 'isReady';
        $!jf_COMPLETE = 'Image loading complete for: ';
        self;
    }

    method jinit_ImageCompleteUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageCompleteUtil();
        self;
    }
    method getInstance_0() {
        $jci_ImageCompleteUtil or org::allbinary::media::image::ImageCompleteUtil.jclinit;
        return $jsf_ImageCompleteUtil__instance;
    }
    method waitForImage_2($image is copy, $name is copy) {
    }
    method isReady_3($image is copy, $name is copy, $timeDelayHelper is copy) {
        my $playnImage = $image;
        my $playnCoreImage = $playnImage.getImage_0();
        if (((!$playnCoreImage.isReady_0()) || (JR.arith('PLUS', $playnCoreImage.width_0(), $playnCoreImage.height_0()) <= 0))) {
            self.handleTimeout_1($name);
            return False;
        }
        if ((!$image.isReady_0())) {
            $image.init_1($image.getImage_0());
            if ((!$image.isReady_0())) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Waiting for Not Ready Image: ') ~ JR.s($image.getName_0())), self, $!jf_ISREADY);
            }
        }
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s($!jf_COMPLETE) ~ JR.s($image.getName_0())), self, $commonStrings.jf_SUCCESS);
        return True;
    }
    method handleTimeout_1($name is copy) {
    }
    method waitForAll_0() {
    }
}


JR.register('org::allbinary::media::image::ImageCompleteUtil', org::allbinary::media::image::ImageCompleteUtil);

