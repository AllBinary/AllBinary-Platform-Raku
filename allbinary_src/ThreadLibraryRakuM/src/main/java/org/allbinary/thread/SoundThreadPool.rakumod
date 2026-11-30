# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_SoundThreadPool;
my $jsf_SoundThreadPool__instance = Any;

class org::allbinary::thread::SoundThreadPool is java::lang::Object {

    submethod TWEAK() { $jci_SoundThreadPool or org::allbinary::thread::SoundThreadPool.jclinit; }

    method jclinit() {
        return if $jci_SoundThreadPool;
        $jci_SoundThreadPool = True;
        $jsf_SoundThreadPool__instance = JR.c('org::allbinary::thread::ThreadPool').new.jinit_ThreadPool_3('Sound', 1, JR.c('org::allbinary::thread::ThreadPool').jsget_NORMAL_PRIORITY);
    }
    method jsget_instance() is rw { $jci_SoundThreadPool or org::allbinary::thread::SoundThreadPool.jclinit; $jsf_SoundThreadPool__instance }

    method initFields_SoundThreadPool() {
        self;
    }

    method jinit_SoundThreadPool_0() {
        self.jinit_Object_0();
        self.initFields_SoundThreadPool();
        self;
    }
    method getInstance_0() {
        $jci_SoundThreadPool or org::allbinary::thread::SoundThreadPool.jclinit;
        return $jsf_SoundThreadPool__instance;
    }
}


JR.register('org::allbinary::thread::SoundThreadPool', org::allbinary::thread::SoundThreadPool);

