# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLUtil;
my $jsf_OpenGLUtil__instance = Any;

class org::allbinary::graphics::opengles::OpenGLUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_renderStrings is rw = Any;
    has $.jf_canvasStrings is rw = Any;
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_preResourceImageUtil is rw = Any;
    has $.jf_lockObject is rw = Any;
    has $.jf_anyType is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_runnableList is rw = Any;
    has $.jf_created is rw = False;
    has $.jf_surfaceCreatedAndInitialized is rw = False;

    submethod TWEAK() { $jci_OpenGLUtil or org::allbinary::graphics::opengles::OpenGLUtil.jclinit; }

    method jclinit() {
        return if $jci_OpenGLUtil;
        $jci_OpenGLUtil = True;
        $jsf_OpenGLUtil__instance = JR.c('org::allbinary::graphics::opengles::OpenGLUtil').new.jinit_OpenGLUtil_0();
    }
    method jsget_instance() is rw { $jci_OpenGLUtil or org::allbinary::graphics::opengles::OpenGLUtil.jclinit; $jsf_OpenGLUtil__instance }

    method initFields_OpenGLUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_renderStrings = JR.c('org::allbinary::graphics::opengles::renderer::RendererStrings').getInstance_0();
        $!jf_canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_preResourceImageUtil = JR.c('org::allbinary::image::PreResourceImageUtil').getInstance_0();
        $!jf_lockObject = JR.c('org::allbinary::thread::SynchObject').new.jinit_SynchObject_0();
        $!jf_anyType = JR.c('org::allbinary::thread::SynchObject').new.jinit_SynchObject_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_runnableList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_created = False;
        $!jf_surfaceCreatedAndInitialized = False;
        self;
    }

    method jinit_OpenGLUtil_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLUtil();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLUtil or org::allbinary::graphics::opengles::OpenGLUtil.jclinit;
        return $jsf_OpenGLUtil__instance;
    }
    method onSurfaceCreated_1($gl is copy) {
        {
            if ((!$!jf_created)) {
                $!jf_created = True;
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL) ~ JR.s(JR.c('org::allbinary::graphics::opengles::OpenGLCapabilities').getInstance_0().toString_0())), self, $!jf_renderStrings.jf_ON_SURFACE_CREATED);
            }
            CATCH { default {
                my $jcaughtN87234 = JR.caught($_);
                if (JR.instanceOf($jcaughtN87234, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN87234;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_renderStrings.jf_ON_SURFACE_CREATED, $e);
                } else {
                    JR.throw($jcaughtN87234);
                }
            } }
        }
    }
    method onSurfaceCreated_2($gl is copy, $loadTextures is copy) {
        {
            $loadTextures.load_1($gl);
            JR.c('org::allbinary::graphics::opengles::OpenGLLogUtil').getInstance_0().logError_1($gl);
            CATCH { default {
                my $jcaughtN87552 = JR.caught($_);
                if (JR.instanceOf($jcaughtN87552, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN87552;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_renderStrings.jf_ON_SURFACE_CREATED, $e);
                } else {
                    JR.throw($jcaughtN87552);
                }
            } }
        }
    }
    method onSurfaceChanged_2($gl is copy, $graphics is copy) {
        if ((!$!jf_surfaceCreatedAndInitialized)) {
            $graphics.init_0();
            $!jf_surfaceCreatedAndInitialized = True;
        }
        $graphics.update_0();
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $progressCanvas.update_1($graphics);
        (JR.c('org::allbinary::image::opengles::OpenGLImageCacheFactory').getInstance_0()).update_1($gl);
        self.processRunnables_0();
        self.set_1($gl);
    }
    method addImage_1($image is copy) {
        my $encapsulateImage = $!jf_preResourceImageUtil.encapsulate_1($image);
        if ((!JR.same($encapsulateImage, $image))) {
            {;
                $!jf_list.add_1($encapsulateImage);
            }
            return $encapsulateImage;
        }
        return $image;
    }
    method clear_0() {
        {;
            $!jf_list.clear_0();
        }
    }
    method addRunnable_1($runnable is copy) {
        {;
            if ((!$!jf_runnableList.contains_1($runnable))) {
                $!jf_runnableList.add_1($runnable);
                $!jf_displayInfoSingleton.add_1($!jf_canvasStrings.jf_SCALED_IMAGES);
            }
        }
    }
    method processRunnables_0() {
        {;
            my $runnable = Any;
            my $size = $!jf_runnableList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $runnable = $!jf_runnableList.get_1($index);
                $runnable.run_0();
            }
            }
            $!jf_runnableList.clear_0();
        }
    }
    method set_1($gl is copy) {
        my $size = $!jf_list.size_0();
        my $image = Any;
        {
            my $index2 = 0;
            loop (; ($index2 < $size); JR.inc('INT', $index2, 1)) {
            $image = $!jf_list.get_1($index2);
            $image.set_1($gl);
        }
        }
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLUtil', org::allbinary::graphics::opengles::OpenGLUtil);

