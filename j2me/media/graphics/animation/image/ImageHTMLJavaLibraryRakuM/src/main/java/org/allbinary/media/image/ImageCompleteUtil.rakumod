# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCompleteUtil;
my $jsf_ImageCompleteUtil__instance = Any;

class org::allbinary::media::image::ImageCompleteUtil is java::lang::Object {
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_allTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_ImageCompleteUtil or org::allbinary::media::image::ImageCompleteUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageCompleteUtil;
        $jci_ImageCompleteUtil = True;
        $jsf_ImageCompleteUtil__instance = JR.c('org::allbinary::media::image::ImageCompleteUtil').new.jinit_ImageCompleteUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageCompleteUtil or org::allbinary::media::image::ImageCompleteUtil.jclinit; $jsf_ImageCompleteUtil__instance }

    method initFields_ImageCompleteUtil() {
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(18000);
        $!jf_allTimeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(120000);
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
        $!jf_timeDelayHelper.setStartTime_0();
        self.waitForATime_3($image, $name, $!jf_timeDelayHelper);
    }
    method isReady_3($image is copy, $name is copy, $timeDelayHelper is copy) {
        my $playnImage = $image;
        if (((!$playnImage.getImage_0().isReady_0()) && (JR.same(JR.arith('PLUS', $playnImage.getImage_0().width_0(), $playnImage.getImage_0().height_0()), 0)))) {
            if ($timeDelayHelper.isTime_0()) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ') ~ JR.s($name))));
            }
            return False;
        }
        return True;
    }
    method waitForATime_3($image is copy, $name is copy, $timeDelayHelper is copy) {
        my $playnImage = $image;
        while (((!$playnImage.getImage_0().isReady_0()) && (JR.same(JR.arith('PLUS', $playnImage.getImage_0().width_0(), $playnImage.getImage_0().height_0()), 0)))) {
            if ($timeDelayHelper.isTime_0()) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ') ~ JR.s($name))));
            }
        }
    }
    method waitForAll_0() {
        $!jf_allTimeDelayHelper.setStartTime_0();
        my $hashtable = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().getHashtable_0();
        my $objectArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($hashtable);
        my $size = $objectArray.elems;
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Total: ') ~ JR.str($size)), self, 'waitForAll');
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.waitForATime_3($hashtable.get_1($objectArray[$index]), $objectArray[$index], $!jf_allTimeDelayHelper);
        }
        }
    }
}


JR.register('org::allbinary::media::image::ImageCompleteUtil', org::allbinary::media::image::ImageCompleteUtil);

