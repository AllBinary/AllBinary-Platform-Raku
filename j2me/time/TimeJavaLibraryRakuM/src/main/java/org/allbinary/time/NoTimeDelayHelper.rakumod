# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::time::TimeDelayHelper;
my $jci_NoTimeDelayHelper;
my $jsf_NoTimeDelayHelper__SINGLETON = Any;

class org::allbinary::time::NoTimeDelayHelper is org::allbinary::time::TimeDelayHelper {

    submethod TWEAK() { $jci_NoTimeDelayHelper or org::allbinary::time::NoTimeDelayHelper.jclinit; }

    method jclinit() {
        return if $jci_NoTimeDelayHelper;
        $jci_NoTimeDelayHelper = True;
        org::allbinary::time::TimeDelayHelper.jclinit;
        $jsf_NoTimeDelayHelper__SINGLETON = JR.c('org::allbinary::time::NoTimeDelayHelper').new.jinit_NoTimeDelayHelper_0();
    }
    method jsget_SINGLETON() is rw { $jci_NoTimeDelayHelper or org::allbinary::time::NoTimeDelayHelper.jclinit; $jsf_NoTimeDelayHelper__SINGLETON }

    method initFields_NoTimeDelayHelper() {
        self;
    }
    method jinit_NoTimeDelayHelper_0() {
        self.jinit_TimeDelayHelper_1(0);
        self.initFields_NoTimeDelayHelper();
        self;
    }
    method isTimeTNT_0() {
        return True;
    }
    method isTimeSinceTNT_1($delay is copy) {
        return True;
    }
    method isTime_1($currentTime is copy) {
        return True;
    }
    method isTimeSince_2($delay is copy, $currentTime is copy) {
        return True;
    }
}


JR.register('org::allbinary::time::NoTimeDelayHelper', org::allbinary::time::NoTimeDelayHelper);

