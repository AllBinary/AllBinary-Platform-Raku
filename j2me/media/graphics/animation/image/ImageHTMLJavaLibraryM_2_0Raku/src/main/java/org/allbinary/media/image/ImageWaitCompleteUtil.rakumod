# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::ImageCompleteUtil;
my $jci_ImageWaitCompleteUtil;

class org::allbinary::media::image::ImageWaitCompleteUtil is org::allbinary::media::image::ImageCompleteUtil {
    has $.jf_logUtil is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_allTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_ImageWaitCompleteUtil or org::allbinary::media::image::ImageWaitCompleteUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageWaitCompleteUtil;
        $jci_ImageWaitCompleteUtil = True;
        org::allbinary::media::image::ImageCompleteUtil.jclinit;
    }

    method initFields_ImageWaitCompleteUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(18000);
        $!jf_allTimeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(120000);
        self;
    }
    method jinit_ImageWaitCompleteUtil_0() {
        self.jinit_ImageCompleteUtil_0();
        self.initFields_ImageWaitCompleteUtil();
        self;
    }
    method waitForImage_2($image is copy, $name is copy) {
        $!jf_timeDelayHelper.setStartTimeTNT_0();
        self.waitForATime_3($image, $name, $!jf_timeDelayHelper);
    }
    method handleTimeout_1($name is copy) {
        if ($!jf_timeDelayHelper.isTimeTNT_0()) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ') ~ JR.s($name))));
        }
    }
    method waitForATime_3($image is copy, $name is copy, $timeDelayHelper is copy) {
        my $playnImage = $image;
        my $playnCoreImage = $playnImage.getImage_0();
        while (((!$playnCoreImage.isReady_0()) || (JR.arith('PLUS', $playnCoreImage.width_0(), $playnCoreImage.height_0()) <= 0))) {
            if ($timeDelayHelper.isTimeTNT_0()) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ') ~ JR.s($name))));
            }
        }
        if ((!$image.isReady_0())) {
            $image.init_1($image.getImage_0());
        }
    }
    method waitForAll_0() {
        $!jf_allTimeDelayHelper.setStartTimeTNT_0();
        my $hashtable = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().getHashtableP_0();
        my $objectArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($hashtable);
        my $size = $objectArray.elems;
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Image Total: ') ~ JR.str($size)), self, 'waitForAll');
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.waitForATime_3($hashtable.get_1($objectArray[$index]), $objectArray[$index], $!jf_allTimeDelayHelper);
        }
        }
    }
}


JR.register('org::allbinary::media::image::ImageWaitCompleteUtil', org::allbinary::media::image::ImageWaitCompleteUtil);

