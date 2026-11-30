# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
my $jci_ProgressCanvasFactory;
my $jsf_ProgressCanvasFactory__PROGRESS_FORM_SCREEN = Any;

class org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory is java::lang::Object {

    submethod TWEAK() { $jci_ProgressCanvasFactory or org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory.jclinit; }

    method jclinit() {
        return if $jci_ProgressCanvasFactory;
        $jci_ProgressCanvasFactory = True;
        $jsf_ProgressCanvasFactory__PROGRESS_FORM_SCREEN = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_PROGRESS_FORM_SCREEN() is rw { $jci_ProgressCanvasFactory or org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory.jclinit; $jsf_ProgressCanvasFactory__PROGRESS_FORM_SCREEN }

    method initFields_ProgressCanvasFactory() {
        self;
    }

    method jinit_ProgressCanvasFactory_0() {
        self.jinit_Object_0();
        self.initFields_ProgressCanvasFactory();
        self;
    }
    method getInstance_0() {
        $jci_ProgressCanvasFactory or org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory.jclinit;
        if ((JR.same($jsf_ProgressCanvasFactory__PROGRESS_FORM_SCREEN, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_ProgressCanvasFactory__PROGRESS_FORM_SCREEN = JR.c('org::allbinary::graphics::canvas::transition::progress::LazyProgressCanvas').new.jinit_LazyProgressCanvas_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        }
        return $jsf_ProgressCanvasFactory__PROGRESS_FORM_SCREEN;
    }
    method getLazyInstance_0() {
        $jci_ProgressCanvasFactory or org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory.jclinit;
        return JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory', org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory);

