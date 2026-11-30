# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThreadFactoryUtil;
my $jsf_ThreadFactoryUtil__instance = Any;

class org::allbinary::thread::ThreadFactoryUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ThreadFactoryUtil or org::allbinary::thread::ThreadFactoryUtil.jclinit; }

    method jclinit() {
        return if $jci_ThreadFactoryUtil;
        $jci_ThreadFactoryUtil = True;
        $jsf_ThreadFactoryUtil__instance = JR.c('org::allbinary::thread::ThreadFactoryUtil').new.jinit_ThreadFactoryUtil_0();
    }
    method jsget_instance() is rw { $jci_ThreadFactoryUtil or org::allbinary::thread::ThreadFactoryUtil.jclinit; $jsf_ThreadFactoryUtil__instance }

    method initFields_ThreadFactoryUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_ThreadFactoryUtil_0() {
        self.jinit_Object_0();
        self.initFields_ThreadFactoryUtil();
        self;
    }
    method getInstance_0() {
        $jci_ThreadFactoryUtil or org::allbinary::thread::ThreadFactoryUtil.jclinit;
        return $jsf_ThreadFactoryUtil__instance;
    }
    method getInstanceGameCanvasRunnable_1($runnable is copy) {
        return self.getInstanceType_2($runnable, $runnable.getType_0());
    }
    method getInstanceForRunnable_1($runnable is copy) {
        return self.getInstanceType_2($runnable, $runnable.getType_0());
    }
    method getInstanceType_2($runnable is copy, $type is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        if (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
            if ((($type == JR.c('org::allbinary::game::displayable::canvas::DemoCanvas').jsget_TYPE) || ($type == JR.c('org::allbinary::game::displayable::canvas::AllBinaryGameCanvas').jsget_TYPE))) {
                my $demoGameSingleThreadStartRunnable = JR.c('org::allbinary::game::displayable::canvas::RunnableCanvasSingleThreadStartRunnable').new.jinit_RunnableCanvasSingleThreadStartRunnable_1($runnable);
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($runnable)).toString_0(), self, $commonStrings.jf_CONSTRUCTOR);
                my $primaryThreadPool = JR.c('org::allbinary::thread::PrimaryThreadPool').getInstance_0();
                $primaryThreadPool.runTask_1($demoGameSingleThreadStartRunnable);
            } else {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Using Pseudo Thread for Runnable under PlayN/HTML5: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($runnable)).toString_0(), self, $commonStrings.jf_CONSTRUCTOR);
                my $primaryThreadPool = JR.c('org::allbinary::thread::PrimaryThreadPool').getInstance_0();
                $primaryThreadPool.runTask_1($runnable);
            }
        }
        my $thread = JR.c('java::lang::Thread').new.jinit_Thread_2($runnable, $runnable.toString_0());
        $!jf_logUtil.putF_3($thread.toString_0(), self, $commonStrings.jf_CONSTRUCTOR);
        return $thread;
    }
    method start_1($thread is copy) {
        $thread.start_0();
    }
}


JR.register('org::allbinary::thread::ThreadFactoryUtil', org::allbinary::thread::ThreadFactoryUtil);

