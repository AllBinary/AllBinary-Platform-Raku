# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::BaseImageLoadingProcessor;
need org::allbinary::thread::ABRunnable;
my $jci_ConcurrentImageLoadingProcessor;
my $jci_ConcurrentImageLoadingProcessor_ImageCacheRunnable;

class org::allbinary::thread::ConcurrentImageLoadingProcessor is org::allbinary::thread::BaseImageLoadingProcessor {
    has $.jf_logUtil is rw = Any;
    has $.jf_runnable is rw = Any;

    submethod TWEAK() { $jci_ConcurrentImageLoadingProcessor or org::allbinary::thread::ConcurrentImageLoadingProcessor.jclinit; }

    method jclinit() {
        return if $jci_ConcurrentImageLoadingProcessor;
        $jci_ConcurrentImageLoadingProcessor = True;
        org::allbinary::thread::BaseImageLoadingProcessor.jclinit;
    }

    method initFields_ConcurrentImageLoadingProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ConcurrentImageLoadingProcessor_1($imageCache is copy) {
        self.jinit_BaseImageLoadingProcessor_0();
        self.initFields_ConcurrentImageLoadingProcessor();
        $!jf_runnable = JR.c('org::allbinary::thread::ConcurrentImageLoadingProcessor_ImageCacheRunnable').new.jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1($imageCache);
        self;
    }
    method runTask_0() {
        if ((!$!jf_runnable.isRunning_0())) {
            JR.c('org::allbinary::thread::ImageThreadPool').getInstance_0().runTask_1($!jf_runnable);
        }
    }
}

class org::allbinary::thread::ConcurrentImageLoadingProcessor_ImageCacheRunnable is org::allbinary::thread::ABRunnable {
    has $.jf_imageCache is rw = Any;

    submethod TWEAK() { $jci_ConcurrentImageLoadingProcessor_ImageCacheRunnable or org::allbinary::thread::ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclinit; }

    method jclinit() {
        return if $jci_ConcurrentImageLoadingProcessor_ImageCacheRunnable;
        $jci_ConcurrentImageLoadingProcessor_ImageCacheRunnable = True;
        org::allbinary::thread::ABRunnable.jclinit;
    }

    method initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable() {
        self;
    }
        method jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1($imageCache is copy) {
            self.jinit_ABRunnable_0();
            self.initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable();
            $!jf_imageCache = $imageCache;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                self.setRunning_1(True);
                $!jf_imageCache.waitForLoadNow_0();
                $!jf_imageCache.loadImages_0();
                $!jf_imageCache.loadRemainingAnimations_0();
                self.setRunning_1(False);
                my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
                if ((!$progressCanvas.jf_inProgress)) {
                    $progressCanvas.endFromInitialLazyLoadingComplete_0();
                }
                CATCH { default {
                    my $jcaughtN81483 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN81483, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN81483;
                self.setRunning_1(False);
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN81483);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::thread::ConcurrentImageLoadingProcessor', org::allbinary::thread::ConcurrentImageLoadingProcessor);
JR.register('org::allbinary::thread::ConcurrentImageLoadingProcessor_ImageCacheRunnable', org::allbinary::thread::ConcurrentImageLoadingProcessor_ImageCacheRunnable);

