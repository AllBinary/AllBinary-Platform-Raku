# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullThread;
my $jsf_NullThread__NULL_THREAD = Any;

class org::allbinary::thread::NullThread is java::lang::Object {

    submethod TWEAK() { $jci_NullThread or org::allbinary::thread::NullThread.jclinit; }

    method jclinit() {
        return if $jci_NullThread;
        $jci_NullThread = True;
        $jsf_NullThread__NULL_THREAD = JR.c('java::lang::Thread').new.jinit_Thread_2(JR.c('org::allbinary::thread::NullRunnable').getInstance_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method jsget_NULL_THREAD() is rw { $jci_NullThread or org::allbinary::thread::NullThread.jclinit; $jsf_NullThread__NULL_THREAD }

    method initFields_NullThread() {
        self;
    }

    method jinit_NullThread_0() {
        self.jinit_Object_0();
        self.initFields_NullThread();
        self;
    }
}


JR.register('org::allbinary::thread::NullThread', org::allbinary::thread::NullThread);

