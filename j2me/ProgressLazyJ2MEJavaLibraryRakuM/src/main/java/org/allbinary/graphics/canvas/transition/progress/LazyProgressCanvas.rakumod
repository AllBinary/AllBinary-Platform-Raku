# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::canvas::transition::progress::ProgressCanvas;
my $jci_LazyProgressCanvas;

class org::allbinary::graphics::canvas::transition::progress::LazyProgressCanvas is org::allbinary::graphics::canvas::transition::progress::ProgressCanvas {

    submethod TWEAK() { $jci_LazyProgressCanvas or org::allbinary::graphics::canvas::transition::progress::LazyProgressCanvas.jclinit; }

    method jclinit() {
        return if $jci_LazyProgressCanvas;
        $jci_LazyProgressCanvas = True;
        org::allbinary::graphics::canvas::transition::progress::ProgressCanvas.jclinit;
    }

    method initFields_LazyProgressCanvas() {
        self;
    }
    method jinit_LazyProgressCanvas_3($title is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ProgressCanvas_3($title, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_LazyProgressCanvas();
        self;
    }
    method start_0() {
        self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::start_0();
        self.jf_hasPainted = False;
    }
    method end_0() {
        {
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_END_METHOD_NAME);
            self.endActual_0();
            self.jf_paintable = self.jf_GAUGE_PAINTABLE;
            JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0().runTask_0();
            JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0().progressEnded_0();
            CATCH { default {
                my $jcaughtN79023 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79023, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79023;
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_END_METHOD_NAME);
                } else {
                    JR.throw($jcaughtN79023);
                }
            } }
        }
    }
    method inGame_0() {
        self.jf_inGameProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
    }
    method endFromInitialLazyLoadingComplete_0() {
        self.org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::endFromInitialLazyLoadingComplete_0();
        self.jf_paintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
    }
    method endIfPaintedSinceStart_0() {
        if (((JR.same(self.jf_paintable, self.jf_GAUGE_PAINTABLE)) && self.jf_hasPainted)) {
            self.endFromInitialLazyLoadingComplete_0();
        }
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::LazyProgressCanvas', org::allbinary::graphics::canvas::transition::progress::LazyProgressCanvas);

