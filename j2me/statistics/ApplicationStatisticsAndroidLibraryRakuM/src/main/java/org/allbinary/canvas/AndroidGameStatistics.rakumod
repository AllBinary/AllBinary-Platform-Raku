# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::BaseGameStatistics;
my $jci_AndroidGameStatistics;

class org::allbinary::canvas::AndroidGameStatistics is org::allbinary::canvas::BaseGameStatistics {
    has $.jf_view is rw = Any;
    has $.jf_totalOnDraws is rw = 0;
    has $.jf_ANDROID_STRING_ARRAY is rw = Any;
    has $.jf_TOTAL_ONDRAWS is rw = Any;
    has $.jf_ONDRAWS_RATE is rw = Any;

    submethod TWEAK() { $jci_AndroidGameStatistics or org::allbinary::canvas::AndroidGameStatistics.jclinit; }

    method jclinit() {
        return if $jci_AndroidGameStatistics;
        $jci_AndroidGameStatistics = True;
        org::allbinary::canvas::BaseGameStatistics.jclinit;
    }

    method initFields_AndroidGameStatistics() {
        $!jf_view = JR.c('org::allbinary::android::view::BaseViewWrapper').jsget_NULL_VIEW_WRAPPER;
        $!jf_ANDROID_STRING_ARRAY = JR.newArray(14, Any);
        $!jf_TOTAL_ONDRAWS = ' Total onDraws: ';
        $!jf_ONDRAWS_RATE = ' onDraws(/10) Sec: ';
        self;
    }
    method jinit_AndroidGameStatistics_0() {
        self.jinit_BaseGameStatistics_0();
        self.initFields_AndroidGameStatistics();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $!jf_ANDROID_STRING_ARRAY.elems); JR.inc('INT', $index, 1)) {
            $!jf_ANDROID_STRING_ARRAY[$index] = $stringUtil.jf_EMPTY_STRING;
        }
        }
        self;
    }
    method initView_1($view is copy) {
        self.org::allbinary::canvas::BaseGameStatistics::init_0();
        $!jf_view = JR.c('org::allbinary::android::view::ViewWrapper').new.jinit_ViewWrapper_1($view);
        $!jf_totalOnDraws = 0;
    }
    method process_0() {
        $!jf_view.postInvalidate_0();
    }
    method nextOnDraw_0() {
        JR.inc('LONG', $!jf_totalOnDraws, 1);
    }
    method toStringArray_0() {
        my $stringArray = self.org::allbinary::canvas::BaseGameStatistics::toStringArray_0();
        {
            my $index = 0;
            loop (; ($index < $stringArray.elems); JR.inc('INT', $index, 1)) {
            $!jf_ANDROID_STRING_ARRAY[$index] = $stringArray[$index];
        }
        }
        my $totalTime = self.getTimeDelayHelper_0().getElapsed_1(self.jf_gameTickTimeDelayHelper.jf_startTime);
        $totalTime = (JR.ldiv($totalTime, 10000));
        $!jf_ANDROID_STRING_ARRAY[10] = $!jf_TOTAL_ONDRAWS;
        $!jf_ANDROID_STRING_ARRAY[11] = JR.c('java::lang::Long').toString_1($!jf_totalOnDraws);
        $!jf_ANDROID_STRING_ARRAY[12] = $!jf_ONDRAWS_RATE;
        $!jf_ANDROID_STRING_ARRAY[13] = JR.c('java::lang::Long').toString_1(JR.ldiv($!jf_totalOnDraws, $totalTime));
        return $!jf_ANDROID_STRING_ARRAY;
    }
    method toString_0() {
        my $totalTime = self.getTimeDelayHelper_0().getElapsed_1(self.jf_gameTickTimeDelayHelper.jf_startTime);
        $totalTime = (JR.ldiv($totalTime, 1000));
        if (($totalTime > 0)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.org::allbinary::canvas::BaseGameStatistics::toStringAt_1($totalTime));
            if (($!jf_totalOnDraws > 0)) {
                $stringBuffer.append_1($!jf_TOTAL_ONDRAWS);
                $stringBuffer.append_1(JR.c('java::lang::Long').toString_1($!jf_totalOnDraws));
                $stringBuffer.append_1($!jf_ONDRAWS_RATE);
                my $drawsOverTime = JR.c('java::lang::Long').toString_1(JR.ldiv($!jf_totalOnDraws, $totalTime));
                $stringBuffer.append_1($drawsOverTime);
            }
            return $stringBuffer.toString_0();
        } else {
            return self.jf_NOT;
        }
    }
}


JR.register('org::allbinary::canvas::AndroidGameStatistics', org::allbinary::canvas::AndroidGameStatistics);

