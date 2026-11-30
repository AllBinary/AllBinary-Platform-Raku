# Generated Code Do Not Modify
# package org.allbinary.game.displayable
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::RepaintBehavior;
my $jci_AlwaysRepaintBehavior;
my $jsf_AlwaysRepaintBehavior__instanceC = Any;

class org::allbinary::game::displayable::AlwaysRepaintBehavior is org::allbinary::game::displayable::RepaintBehavior {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_AlwaysRepaintBehavior or org::allbinary::game::displayable::AlwaysRepaintBehavior.jclinit; }

    method jclinit() {
        return if $jci_AlwaysRepaintBehavior;
        $jci_AlwaysRepaintBehavior = True;
        org::allbinary::game::displayable::RepaintBehavior.jclinit;
        $jsf_AlwaysRepaintBehavior__instanceC = JR.c('org::allbinary::game::displayable::AlwaysRepaintBehavior').new.jinit_AlwaysRepaintBehavior_0();
    }
    method jsget_instanceC() is rw { $jci_AlwaysRepaintBehavior or org::allbinary::game::displayable::AlwaysRepaintBehavior.jclinit; $jsf_AlwaysRepaintBehavior__instanceC }

    method initFields_AlwaysRepaintBehavior() {
        $!jf_NAME = 'AlwaysRepaintBehavior';
        self;
    }

    method jinit_AlwaysRepaintBehavior_0() {
        self.jinit_RepaintBehavior_0();
        self.initFields_AlwaysRepaintBehavior();
        self;
    }
    method getInstance_0() {
        $jci_AlwaysRepaintBehavior or org::allbinary::game::displayable::AlwaysRepaintBehavior.jclinit;
        return $jsf_AlwaysRepaintBehavior__instanceC;
    }
    method repaint_1($canvas is copy) {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        if ($features.isFeature_1($openGLFeatureFactory.jf_OPENGL)) {
            JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().process_0();
        } else {
            my $thread = JR.c('java::lang::Thread').new.jinit_Thread_2(JR.c('org::allbinary::game::displayable::RepaintRunnable').new.jinit_RepaintRunnable_1($canvas), $!jf_NAME);
            $thread.start_0();
        }
    }
    method onChangeRepaint_1($canvas is copy) {
    }
}


JR.register('org::allbinary::game::displayable::AlwaysRepaintBehavior', org::allbinary::game::displayable::AlwaysRepaintBehavior);

