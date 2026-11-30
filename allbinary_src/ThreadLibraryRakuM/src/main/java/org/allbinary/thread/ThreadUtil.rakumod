# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThreadUtil;
my $jsf_ThreadUtil__instance = Any;

class org::allbinary::thread::ThreadUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_JOIN is rw = Any;

    submethod TWEAK() { $jci_ThreadUtil or org::allbinary::thread::ThreadUtil.jclinit; }

    method jclinit() {
        return if $jci_ThreadUtil;
        $jci_ThreadUtil = True;
        $jsf_ThreadUtil__instance = JR.c('org::allbinary::thread::ThreadUtil').new.jinit_ThreadUtil_0();
    }
    method jsget_instance() is rw { $jci_ThreadUtil or org::allbinary::thread::ThreadUtil.jclinit; $jsf_ThreadUtil__instance }

    method initFields_ThreadUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_JOIN = 'join';
        self;
    }

    method jinit_ThreadUtil_0() {
        self.jinit_Object_0();
        self.initFields_ThreadUtil();
        self;
    }
    method getInstance_0() {
        $jci_ThreadUtil or org::allbinary::thread::ThreadUtil.jclinit;
        return $jsf_ThreadUtil__instance;
    }
    method isRunning_1($thread is copy) {
        if (((($thread).defined) && $thread.isAlive_0())) {
            return True;
        } else {
            return False;
        }
    }
    method join_1($thread is copy) {
        if (JR.c('org::allbinary::thread::ThreadUtil').getInstance_0().isRunning_1($thread)) {
            $!jf_logUtil.putF_3('Waiting for Thread To Join/End', self, $!jf_JOIN);
            $thread.join_0();
        }
    }
}


JR.register('org::allbinary::thread::ThreadUtil', org::allbinary::thread::ThreadUtil);

