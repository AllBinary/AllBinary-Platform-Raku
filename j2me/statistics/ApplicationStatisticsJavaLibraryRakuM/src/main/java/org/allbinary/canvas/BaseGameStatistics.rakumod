# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseGameStatistics;

class org::allbinary::canvas::BaseGameStatistics is java::lang::Object {
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_updateDelayHelper is rw = Any;
    has $.jf_totalRefreshes is rw = 0;
    has $.jf_totalFrames is rw = 0;
    has $.jf_gameTickTimeDelayHelper is rw = Any;
    has $.jf_DEFAULT_SCALE_FACTOR is rw = 0;
    has $.jf_NOT is rw = Any;
    has $.jf_EMPTY_STRING is rw = Any;
    has $.jf_STRING_ARRAY is rw = Any;
    has $.jf_SPACE_CHAR is rw = 0;
    has $.jf_PLUS_CHAR is rw = 0;
    has $.jf_X_CHAR is rw = 0;
    has $.jf_CHAR_ARRAY is rw = Any;
    has $.jf_primitiveLongSingleton is rw = Any;

    submethod TWEAK() { $jci_BaseGameStatistics or org::allbinary::canvas::BaseGameStatistics.jclinit; }

    method jclinit() {
        return if $jci_BaseGameStatistics;
        $jci_BaseGameStatistics = True;
    }

    method initFields_BaseGameStatistics() {
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(JR.c('java::lang::Integer').jsget_MAX_VALUE);
        $!jf_updateDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(2000);
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        $!jf_DEFAULT_SCALE_FACTOR = JR.c('org::allbinary::logic::math::ScaleFactorFactory').getInstance_0().jf_DEFAULT_SCALE_FACTOR;
        $!jf_NOT = 'Not enough Time to Calculate';
        $!jf_EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_STRING_ARRAY = [' Total Time: ', $!jf_EMPTY_STRING, ' Total Frames: ', $!jf_EMPTY_STRING, ' Frames/10 Sec: ', $!jf_EMPTY_STRING, ' Total Paints: ', $!jf_EMPTY_STRING, ' Paints/10 Sec: ', $!jf_EMPTY_STRING,];
        $!jf_SPACE_CHAR = 32;
        $!jf_PLUS_CHAR = 43;
        $!jf_X_CHAR = 88;
        $!jf_CHAR_ARRAY = [[70, 114, 97, 109, 101, 115, 47, 49, 48, 32, 83, 101, 99, 58,], [88, 88,], [80, 97, 105, 110, 116, 115, 47, 49, 48, 32, 83, 101, 99, 58,], [88, 88,],];
        $!jf_primitiveLongSingleton = JR.c('org::allbinary::logic::math::PrimitiveLongSingleton').getInstance_0();
        self;
    }
    method jinit_BaseGameStatistics_0() {
        self.jinit_Object_0();
        self.initFields_BaseGameStatistics();
        self;
    }
    method init_0() {
        $!jf_timeDelayHelper.setStartTimeTNT_0();
        $!jf_totalRefreshes = 0;
        $!jf_totalFrames = 0;
    }
    method add_1($string is copy) {
    }
    method process_0() {
    }
    method nextFrame_0() {
        JR.inc('LONG', $!jf_totalFrames, 1);
    }
    method nextRefresh_0() {
        JR.inc('LONG', $!jf_totalRefreshes, 1);
    }
    method getRefreshRate_0() {
        my $elapsed = $!jf_timeDelayHelper.getElapsed_1($!jf_gameTickTimeDelayHelper.jf_startTime);
        if (($elapsed > 1)) {
            my $time = JR.i16((JR.ldiv($!jf_totalRefreshes, (JR.lshr($elapsed, $!jf_DEFAULT_SCALE_FACTOR)))));
            return $time;
        } else {
            return 0;
        }
    }
    method getTimeDelayHelper_0() {
        return $!jf_timeDelayHelper;
    }
    method to2DCharArray_0() {
        my $totalTime = $!jf_timeDelayHelper.getElapsed_1($!jf_gameTickTimeDelayHelper.jf_startTime);
        $totalTime = (JR.lshr($totalTime, $!jf_DEFAULT_SCALE_FACTOR));
        if ((($totalTime > 0) && $!jf_updateDelayHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime))) {
            my $framesPerSec = JR.i32((JR.ldiv($!jf_totalFrames, $totalTime)));
            if (($framesPerSec < 10)) {
                $!jf_CHAR_ARRAY[1][0] = $!jf_SPACE_CHAR;
                $!jf_CHAR_ARRAY[1][1] = $!jf_primitiveLongSingleton.jf_NUMBER_CHAR_ARRAY[$framesPerSec];
            } elsif (($framesPerSec < 100)) {
                my $tens = JR.idiv($framesPerSec, 10);
                my $removeTens = JR.i32($tens * 10);
                $!jf_CHAR_ARRAY[1][0] = $!jf_primitiveLongSingleton.jf_NUMBER_CHAR_ARRAY[$tens];
                $!jf_CHAR_ARRAY[1][1] = $!jf_primitiveLongSingleton.jf_NUMBER_CHAR_ARRAY[JR.i32($framesPerSec - $removeTens)];
            } else {
                $!jf_CHAR_ARRAY[1][0] = $!jf_PLUS_CHAR;
                $!jf_CHAR_ARRAY[1][1] = $!jf_PLUS_CHAR;
            }
            my $refreshesPerSec = JR.i32((JR.ldiv($!jf_totalRefreshes, $totalTime)));
            if (($refreshesPerSec < 10)) {
                $!jf_CHAR_ARRAY[3][0] = $!jf_X_CHAR;
                $!jf_CHAR_ARRAY[3][1] = $!jf_primitiveLongSingleton.jf_NUMBER_CHAR_ARRAY[$refreshesPerSec];
            } elsif (($refreshesPerSec < 100)) {
                my $tens = JR.idiv($refreshesPerSec, 10);
                my $removeTens = JR.i32($tens * 10);
                $!jf_CHAR_ARRAY[3][0] = $!jf_primitiveLongSingleton.jf_NUMBER_CHAR_ARRAY[JR.idiv($refreshesPerSec, 10)];
                $!jf_CHAR_ARRAY[3][1] = $!jf_primitiveLongSingleton.jf_NUMBER_CHAR_ARRAY[JR.i32($refreshesPerSec - $removeTens)];
            } else {
                $!jf_CHAR_ARRAY[3][0] = $!jf_PLUS_CHAR;
                $!jf_CHAR_ARRAY[3][1] = $!jf_PLUS_CHAR;
            }
        }
        return $!jf_CHAR_ARRAY;
    }
    method toStringArray_0() {
        my $totalTime = $!jf_timeDelayHelper.getElapsed_1($!jf_gameTickTimeDelayHelper.jf_startTime);
        $totalTime = (JR.ldiv($totalTime, 10000));
        if (($totalTime > 0)) {
            $!jf_STRING_ARRAY[1] = JR.c('java::lang::Long').toString_1($totalTime);
            $!jf_STRING_ARRAY[3] = JR.c('java::lang::Long').toString_1($!jf_totalFrames);
            $!jf_STRING_ARRAY[5] = JR.c('java::lang::Long').toString_1(JR.ldiv($!jf_totalFrames, $totalTime));
            $!jf_STRING_ARRAY[7] = JR.c('java::lang::Long').toString_1($!jf_totalRefreshes);
            $!jf_STRING_ARRAY[9] = JR.c('java::lang::Long').toString_1(JR.ldiv($!jf_totalRefreshes, $totalTime));
        } else {
            my $string = $!jf_EMPTY_STRING;
            $!jf_STRING_ARRAY[1] = $string;
            $!jf_STRING_ARRAY[3] = $string;
            $!jf_STRING_ARRAY[5] = $string;
            $!jf_STRING_ARRAY[7] = $string;
            $!jf_STRING_ARRAY[9] = $string;
        }
        return $!jf_STRING_ARRAY;
    }
    method toStringAt_1($totalTime is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_STRING_ARRAY[0]);
        $stringBuffer.appendlong_1($totalTime);
        $stringBuffer.append_1($!jf_STRING_ARRAY[2]);
        $stringBuffer.appendlong_1($!jf_totalFrames);
        $stringBuffer.append_1($!jf_STRING_ARRAY[4]);
        $stringBuffer.appendlong_1(JR.ldiv($!jf_totalFrames, $totalTime));
        if (($!jf_totalRefreshes > 0)) {
            $stringBuffer.append_1($!jf_STRING_ARRAY[6]);
            $stringBuffer.appendlong_1($!jf_totalRefreshes);
            $stringBuffer.append_1($!jf_STRING_ARRAY[8]);
            $stringBuffer.appendlong_1(JR.ldiv($!jf_totalRefreshes, $totalTime));
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        }
        return $stringBuffer.toString_0();
    }
    method toString_0() {
        my $totalTime = $!jf_timeDelayHelper.getElapsed_1($!jf_gameTickTimeDelayHelper.jf_startTime);
        $totalTime = (JR.ldiv($totalTime, 1000));
        if (($totalTime > 0)) {
            return self.toStringAt_1($totalTime);
        } else {
            return $!jf_NOT;
        }
    }
}


JR.register('org::allbinary::canvas::BaseGameStatistics', org::allbinary::canvas::BaseGameStatistics);

