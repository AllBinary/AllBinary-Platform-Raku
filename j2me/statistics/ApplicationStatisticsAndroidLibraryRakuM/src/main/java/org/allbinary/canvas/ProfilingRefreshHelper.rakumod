# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::AndroidGameStatistics;
my $jci_ProfilingRefreshHelper;
my $jsf_ProfilingRefreshHelper__instance = Any;

class org::allbinary::canvas::ProfilingRefreshHelper is org::allbinary::canvas::AndroidGameStatistics {
    has $.jf_firstTime is rw = False;
    has $.jf_bestFrameProcessingTime is rw = 0;
    has $.jf_worstFrameProcessingTime is rw = 0;
    has $.jf_frameProcessingTimeElapsed is rw = 0;

    submethod TWEAK() { $jci_ProfilingRefreshHelper or org::allbinary::canvas::ProfilingRefreshHelper.jclinit; }

    method jclinit() {
        return if $jci_ProfilingRefreshHelper;
        $jci_ProfilingRefreshHelper = True;
        org::allbinary::canvas::AndroidGameStatistics.jclinit;
        $jsf_ProfilingRefreshHelper__instance = JR.c('org::allbinary::canvas::ProfilingRefreshHelper').new.jinit_ProfilingRefreshHelper_0();
    }
    method jsget_instance() is rw { $jci_ProfilingRefreshHelper or org::allbinary::canvas::ProfilingRefreshHelper.jclinit; $jsf_ProfilingRefreshHelper__instance }

    method initFields_ProfilingRefreshHelper() {
        $!jf_firstTime = True;
        self;
    }
    method getInstance_0() {
        $jci_ProfilingRefreshHelper or org::allbinary::canvas::ProfilingRefreshHelper.jclinit;
        return $jsf_ProfilingRefreshHelper__instance;
    }
    method jinit_ProfilingRefreshHelper_0() {
        self.jinit_AndroidGameStatistics_0();
        self.initFields_ProfilingRefreshHelper();
        self;
    }
    method initView_1($view is copy) {
        self.org::allbinary::canvas::AndroidGameStatistics::initView_1($view);
        $!jf_frameProcessingTimeElapsed = self.getTimeDelayHelper_0().getStartTime_0();
        $!jf_bestFrameProcessingTime = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        $!jf_worstFrameProcessingTime = 0;
    }
    method nextFrame_0() {
        $!jf_frameProcessingTimeElapsed = JR.i64(JR.c('java::lang::System').currentTimeMillis_0() - $!jf_frameProcessingTimeElapsed);
        if (($!jf_firstTime != True)) {
            if (($!jf_frameProcessingTimeElapsed > $!jf_worstFrameProcessingTime)) {
                $!jf_worstFrameProcessingTime = JR.i32($!jf_frameProcessingTimeElapsed);
            }
            if (($!jf_frameProcessingTimeElapsed < $!jf_bestFrameProcessingTime)) {
                $!jf_bestFrameProcessingTime = JR.i32($!jf_frameProcessingTimeElapsed);
            }
        } else {
            $!jf_firstTime = False;
        }
        self.org::allbinary::canvas::AndroidGameStatistics::nextFrame_0();
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.org::allbinary::canvas::AndroidGameStatistics::toString_0()).append_1(' Worst: ').appendint_1($!jf_worstFrameProcessingTime).append_1(' Best: ').appendint_1($!jf_bestFrameProcessingTime).toString_0();
    }
}


JR.register('org::allbinary::canvas::ProfilingRefreshHelper', org::allbinary::canvas::ProfilingRefreshHelper);

