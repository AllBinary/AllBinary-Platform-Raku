# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_StupidTimer;

class org::allbinary::time::StupidTimer is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_nullUtil is rw = Any;
    has $.jf_threadObjectUtil is rw = Any;

    submethod TWEAK() { $jci_StupidTimer or org::allbinary::time::StupidTimer.jclinit; }

    method jclinit() {
        return if $jci_StupidTimer;
        $jci_StupidTimer = True;
    }

    method initFields_StupidTimer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_nullUtil = JR.c('org::allbinary::logic::NullUtil').getInstance_0();
        $!jf_threadObjectUtil = JR.c('org::allbinary::thread::ThreadObjectUtil').getInstance_0();
        self;
    }

    method jinit_StupidTimer_0() {
        self.jinit_Object_0();
        self.initFields_StupidTimer();
        self;
    }
    method visitBool_1($visitorInterface is copy) {
        my $result = $visitorInterface.visit_1($!jf_nullUtil.jf_NULL_OBJECT);
        my $result2 = $result.booleanValue_0();
        return $result2;
    }
    method visit_2($visitorInterface is copy, $timeDelayHelper is copy) {
        my $tookTooLong = False;
        my $WAITING_FOR = 'Waiting for: ';
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($WAITING_FOR).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($visitorInterface)).toString_0(), self, $!jf_commonStrings.jf_VISIT);
        my $index = 0;
        while (self.visitBool_1($visitorInterface)) {
            if ((JR.irem($index, 10) == 0)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($WAITING_FOR).appendint_1($index).toString_0(), self, $!jf_commonStrings.jf_VISIT);
            }
            JR.inc('INT', $index, 1);
            {;
                $!jf_threadObjectUtil.waitObjectFor_2(self, 1800);
            }
            if ($timeDelayHelper.isTimeTNT_0()) {
                $tookTooLong = True;
                last;
            }
        }
        if ($tookTooLong) {
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_VISIT, JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Took Too Long: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($visitorInterface)).toString_0()));
        } else {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($timeDelayHelper.toString_0(), self, $!jf_commonStrings.jf_VISIT);
        }
    }
    method stopWaiting_0() {
        {;
            $!jf_threadObjectUtil.notifyObject_1(self);
        }
    }
}


JR.register('org::allbinary::time::StupidTimer', org::allbinary::time::StupidTimer);

