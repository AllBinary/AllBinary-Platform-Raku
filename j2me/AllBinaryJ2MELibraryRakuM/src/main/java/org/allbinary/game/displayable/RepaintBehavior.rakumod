# Generated Code Do Not Modify
# package org.allbinary.game.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_RepaintBehavior;
my $jsf_RepaintBehavior__instance = Any;

class org::allbinary::game::displayable::RepaintBehavior is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_RepaintBehavior or org::allbinary::game::displayable::RepaintBehavior.jclinit; }

    method jclinit() {
        return if $jci_RepaintBehavior;
        $jci_RepaintBehavior = True;
        $jsf_RepaintBehavior__instance = JR.c('org::allbinary::game::displayable::RepaintBehavior').new.jinit_RepaintBehavior_0();
    }
    method jsget_instance() is rw { $jci_RepaintBehavior or org::allbinary::game::displayable::RepaintBehavior.jclinit; $jsf_RepaintBehavior__instance }

    method initFields_RepaintBehavior() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_NAME = 'RepaintBehavior';
        self;
    }

    method jinit_RepaintBehavior_0() {
        self.jinit_Object_0();
        self.initFields_RepaintBehavior();
        self;
    }
    method getInstance_0() {
        $jci_RepaintBehavior or org::allbinary::game::displayable::RepaintBehavior.jclinit;
        return $jsf_RepaintBehavior__instance;
    }
    method repaint_1($canvas is copy) {
    }
    method onChangeRepaint_1($canvas is copy) {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        if ($features.isFeature_1($openGLFeatureFactory.jf_OPENGL)) {
            JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().process_0();
        } else {
            my $thread = JR.c('java::lang::Thread').new.jinit_Thread_2(JR.c('org::allbinary::game::displayable::RepaintRunnable').new.jinit_RepaintRunnable_1($canvas), $!jf_NAME);
            $thread.start_0();
        }
    }
}


JR.register('org::allbinary::game::displayable::RepaintBehavior', org::allbinary::game::displayable::RepaintBehavior);

