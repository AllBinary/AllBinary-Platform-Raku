# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeStampUtil;
my $jsf_TimeStampUtil__instance = Any;

class org::allbinary::time::TimeStampUtil is java::lang::Object {
    has $.jf_simpleDataFormat is rw = Any;

    submethod TWEAK() { $jci_TimeStampUtil or org::allbinary::time::TimeStampUtil.jclinit; }

    method jclinit() {
        return if $jci_TimeStampUtil;
        $jci_TimeStampUtil = True;
        $jsf_TimeStampUtil__instance = JR.c('org::allbinary::time::TimeStampUtil').new.jinit_TimeStampUtil_0();
    }
    method jsget_instance() is rw { $jci_TimeStampUtil or org::allbinary::time::TimeStampUtil.jclinit; $jsf_TimeStampUtil__instance }

    method initFields_TimeStampUtil() {
        $!jf_simpleDataFormat = JR.c('java::text::SimpleDateFormat').new.jinit_SimpleDateFormat_1('yyyy-MM-dd HH:mm:ss.SSS');
        self;
    }
    method getInstance_0() {
        $jci_TimeStampUtil or org::allbinary::time::TimeStampUtil.jclinit;
        return $jsf_TimeStampUtil__instance;
    }
    method jinit_TimeStampUtil_0() {
        self.jinit_Object_0();
        self.initFields_TimeStampUtil();
        self;
    }
    method getAsString_0() {
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $date = $calendar.getTime_0();
        return $!jf_simpleDataFormat.format_1($date);
    }
}


JR.register('org::allbinary::time::TimeStampUtil', org::allbinary::time::TimeStampUtil);

