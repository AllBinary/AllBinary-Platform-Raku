# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeStampUtil;
my $jsf_TimeStampUtil__instance = Any;

class org::allbinary::time::TimeStampUtil is java::lang::Object {

    submethod TWEAK() { $jci_TimeStampUtil or org::allbinary::time::TimeStampUtil.jclinit; }

    method jclinit() {
        return if $jci_TimeStampUtil;
        $jci_TimeStampUtil = True;
        $jsf_TimeStampUtil__instance = JR.c('org::allbinary::time::TimeStampUtil').new.jinit_TimeStampUtil_0();
    }
    method jsget_instance() is rw { $jci_TimeStampUtil or org::allbinary::time::TimeStampUtil.jclinit; $jsf_TimeStampUtil__instance }

    method initFields_TimeStampUtil() {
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
        my $simpleDataFormat = JR.c('com::google::gwt::i18n::client::DateTimeFormat').getFormat_1('yyyy-MM-dd HH:mm:ss.SSS');
        my $date = JR.c('java::util::Date').new.jinit_Date_0();
        return $simpleDataFormat.format_1($date);
    }
}


JR.register('org::allbinary::time::TimeStampUtil', org::allbinary::time::TimeStampUtil);

