# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::comparison::ImageComparisonResultsListener;
my $jci_SaveImageComparisonWorker;

class org::allbinary::media::image::comparison::SaveImageComparisonWorker is java::lang::Object does org::allbinary::media::image::comparison::ImageComparisonResultsListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_running is rw = False;
    has $.jf_imageComparisonInfoVector is rw = Any;

    submethod TWEAK() { $jci_SaveImageComparisonWorker or org::allbinary::media::image::comparison::SaveImageComparisonWorker.jclinit; }

    method jclinit() {
        return if $jci_SaveImageComparisonWorker;
        $jci_SaveImageComparisonWorker = True;
    }

    method initFields_SaveImageComparisonWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageComparisonInfoVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_SaveImageComparisonWorker_0() {
        self.jinit_Object_0();
        self.initFields_SaveImageComparisonWorker();
        self;
    }
    method onImageComparisonResultsEvent_1($imageComparisonResultsEvent is copy) {
        $!jf_imageComparisonInfoVector.add_1($imageComparisonResultsEvent);
        self.run_0();
    }
    method onEvent_1($allBinaryEventObject is copy) {
        self.onImageComparisonResultsEvent_1($allBinaryEventObject);
    }
    method isRunning_0() {
        return $!jf_running;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(True);
            my $timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1000);
            $timeHelper.setStartTimeTNT_0();
            my $imageComparisonResultsEvent = $!jf_imageComparisonInfoVector.get_1(0);
            my $imageComparisonInfo = $imageComparisonResultsEvent.getImageComparisonResult_0();
            $!jf_logUtil.putF_3($imageComparisonInfo.toString_0(), self, $!jf_commonStrings.jf_RUN);
            JR.c('org::allbinary::media::image::comparison::ComparisonImageInputOutput').new.jinit_ComparisonImageInputOutput_0().save_2($imageComparisonInfo, $imageComparisonInfo.getFrameTwo_0());
            $!jf_imageComparisonInfoVector.remove_1($imageComparisonInfo);
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN69703 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69703, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69703;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN69703);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::image::comparison::SaveImageComparisonWorker', org::allbinary::media::image::comparison::SaveImageComparisonWorker);

