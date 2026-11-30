# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThreadObjectUtil;
my $jsf_ThreadObjectUtil__instance = Any;

class org::allbinary::thread::ThreadObjectUtil is java::lang::Object {
    has $.jf_NULL_PRIORITY_RUNNABLE is rw = Any;

    submethod TWEAK() { $jci_ThreadObjectUtil or org::allbinary::thread::ThreadObjectUtil.jclinit; }

    method jclinit() {
        return if $jci_ThreadObjectUtil;
        $jci_ThreadObjectUtil = True;
        $jsf_ThreadObjectUtil__instance = JR.c('org::allbinary::thread::ThreadObjectUtil').new.jinit_ThreadObjectUtil_0();
    }
    method jsget_instance() is rw { $jci_ThreadObjectUtil or org::allbinary::thread::ThreadObjectUtil.jclinit; $jsf_ThreadObjectUtil__instance }

    method initFields_ThreadObjectUtil() {
        $!jf_NULL_PRIORITY_RUNNABLE = JR.c('org::allbinary::thread::NullPriorityRunnable').new.jinit_NullPriorityRunnable_0();
        self;
    }

    method jinit_ThreadObjectUtil_0() {
        self.jinit_Object_0();
        self.initFields_ThreadObjectUtil();
        self;
    }
    method getInstance_0() {
        $jci_ThreadObjectUtil or org::allbinary::thread::ThreadObjectUtil.jclinit;
        return $jsf_ThreadObjectUtil__instance;
    }
    method notifyObject_1($anyType is copy) {
        $anyType.notify_0();
    }
    method waitObject_1($anyType is copy) {
        $anyType.wait_0();
    }
    method waitObjectFor_2($anyType is copy, $delay is copy) {
        JR.c('org::allbinary::TsUtil').getInstance_0().waitFor_2($anyType, $delay);
    }
    method processThread_1($runnable is copy) {
        my $thread = JR.c('java::lang::Thread').new.jinit_Thread_1($runnable);
        $thread.start_0();
    }
}


JR.register('org::allbinary::thread::ThreadObjectUtil', org::allbinary::thread::ThreadObjectUtil);

