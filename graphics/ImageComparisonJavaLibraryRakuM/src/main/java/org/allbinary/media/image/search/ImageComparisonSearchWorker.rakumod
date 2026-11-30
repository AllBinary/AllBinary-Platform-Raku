# Generated Code Do Not Modify
# package org.allbinary.media.image.search
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
need org::allbinary::media::image::comparison::ImageComparisonResultsListener;
my $jci_ImageComparisonSearchWorker;

class org::allbinary::media::image::search::ImageComparisonSearchWorker is org::allbinary::logic::util::event::handler::BasicEventHandler does org::allbinary::media::image::comparison::ImageComparisonResultsListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageComparisonInfoVector is rw = Any;
    has $.jf_index is rw = 0;
    has $.jf_running is rw = False;
    has $.jf_imageSearchConstraintsInterface is rw = Any;

    submethod TWEAK() { $jci_ImageComparisonSearchWorker or org::allbinary::media::image::search::ImageComparisonSearchWorker.jclinit; }

    method jclinit() {
        return if $jci_ImageComparisonSearchWorker;
        $jci_ImageComparisonSearchWorker = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }

    method initFields_ImageComparisonSearchWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ImageComparisonSearchWorker_1($imageSearchConstraintsInterface is copy) {
        self.jinit_BasicEventHandler_0();
        self.initFields_ImageComparisonSearchWorker();
        $!jf_imageComparisonInfoVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_imageSearchConstraintsInterface = $imageSearchConstraintsInterface;
        self;
    }
    method onImageComparisonResultsEvent_1($imageComparisonResultsEvent is copy) {
        $!jf_imageComparisonInfoVector.add_1($imageComparisonResultsEvent.getImageComparisonResult_0());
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
            my $imageComparisonInfo = $!jf_imageComparisonInfoVector.get_1(0);
            $!jf_logUtil.putF_3($imageComparisonInfo.toString_0(), self, $!jf_commonStrings.jf_RUN);
            my $latestBufferedImage = $imageComparisonInfo.getBufferedImages_0()[1];
            $!jf_imageComparisonInfoVector.remove_1($imageComparisonInfo);
            JR.inc('LONG', $!jf_index, 1);
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(False);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN70155 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70155, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70155;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN70155);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::image::search::ImageComparisonSearchWorker', org::allbinary::media::image::search::ImageComparisonSearchWorker);

