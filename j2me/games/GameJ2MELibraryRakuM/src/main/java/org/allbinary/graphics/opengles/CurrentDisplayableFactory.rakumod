# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_CurrentDisplayableFactory;
my $jsf_CurrentDisplayableFactory__instance = Any;

class org::allbinary::graphics::opengles::CurrentDisplayableFactory is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_canvasStrings is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_SET_DISPLAYABLE is rw = Any;
    has $.jf_SET_RUNNABLE is rw = Any;
    has $.jf_CLEAR_RUNNABLE is rw = Any;
    has $.jf_SET_USED_RUNNABLE is rw = Any;
    has $.jf_RUNNABLE is rw = Any;
    has $.jf_RUNNABLE_WAS_ALREADY_IN_USE is rw = Any;
    has $.jf_DEFAULT_CHILD_NAME_LIST is rw = Any;
    has $.jf_displayable is rw = Any;
    has $.jf_openGlReadydisplayable is rw = Any;
    has $.jf_runnable is rw = Any;
    has $.jf_usedRunnable is rw = Any;

    submethod TWEAK() { $jci_CurrentDisplayableFactory or org::allbinary::graphics::opengles::CurrentDisplayableFactory.jclinit; }

    method jclinit() {
        return if $jci_CurrentDisplayableFactory;
        $jci_CurrentDisplayableFactory = True;
        $jsf_CurrentDisplayableFactory__instance = JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').new.jinit_CurrentDisplayableFactory_0();
    }
    method jsget_instance() is rw { $jci_CurrentDisplayableFactory or org::allbinary::graphics::opengles::CurrentDisplayableFactory.jclinit; $jsf_CurrentDisplayableFactory__instance }

    method initFields_CurrentDisplayableFactory() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_SET_DISPLAYABLE = 'setDisplayable';
        $!jf_SET_RUNNABLE = 'setRunnable';
        $!jf_CLEAR_RUNNABLE = 'clearRunnable';
        $!jf_SET_USED_RUNNABLE = 'setUsedRunnable';
        $!jf_RUNNABLE = 'Runnable: ';
        $!jf_RUNNABLE_WAS_ALREADY_IN_USE = 'Runnable was already in use: ';
        $!jf_DEFAULT_CHILD_NAME_LIST = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_displayable = JR.c('org::allbinary::game::displayable::canvas::NullDisplayable').getInstance_0();
        $!jf_openGlReadydisplayable = JR.c('org::allbinary::game::displayable::canvas::NullDisplayable').getInstance_0();
        $!jf_runnable = JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0();
        $!jf_usedRunnable = JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_CurrentDisplayableFactory or org::allbinary::graphics::opengles::CurrentDisplayableFactory.jclinit;
        return $jsf_CurrentDisplayableFactory__instance;
    }
    method jinit_CurrentDisplayableFactory_0() {
        self.jinit_Object_0();
        self.initFields_CurrentDisplayableFactory();
        $!jf_DEFAULT_CHILD_NAME_LIST.add_1($!jf_canvasStrings.jf_ABOUT);
        $!jf_DEFAULT_CHILD_NAME_LIST.add_1($!jf_canvasStrings.jf_OPTIONS);
        $!jf_DEFAULT_CHILD_NAME_LIST.add_1(JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas').jsget_NAME);
        $!jf_DEFAULT_CHILD_NAME_LIST.add_1(JR.c('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas').jsget_NAME);
        $!jf_DEFAULT_CHILD_NAME_LIST.add_1(JR.c('org::allbinary::game::score::displayable::HighScoresCanvas').jsget_NAME);
        self;
    }
    method setMyCanvas_1($displayable is copy) {
        if (JR.instanceOf($!jf_displayable, JR.c('org::allbinary::graphics::displayable::MyCanvas'))) {
            if ($displayable.hasChild_1($!jf_displayable)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Child Displayable is already set for: ').append_1($!jf_stringUtil.toString_1($displayable)).toString_0(), self, $!jf_SET_DISPLAYABLE);
                return;
            }
        }
        self.setDisplayable_1($displayable);
    }
    method setDisplayable_1($displayable is copy) {
        $!jf_displayable = $displayable;
        self.setOpenGlReadydisplayable_1($displayable);
    }
    method setOpenGlReadydisplayable_1($openGlReadydisplayable is copy) {
        $!jf_openGlReadydisplayable = $openGlReadydisplayable;
        self.update_0();
    }
    method getOpenGlReadydisplayable_0() {
        return $!jf_openGlReadydisplayable;
    }
    method setRunnable_1($runnable is copy) {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_RUNNABLE).append_1($!jf_stringUtil.toString_1($runnable)).toString_0(), self, $!jf_SET_RUNNABLE);
        $!jf_runnable = $runnable;
        if ((!JR.same($!jf_usedRunnable, $!jf_runnable))) {
            self.update_0();
        } else {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_RUNNABLE_WAS_ALREADY_IN_USE).append_1($!jf_stringUtil.toString_1($runnable)).toString_0(), self, $!jf_SET_RUNNABLE);
        }
    }
    method clearRunnable_0() {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_RUNNABLE).append_1($!jf_stringUtil.toString_1(JR.c('org::allbinary::thread::NullRunnable').getInstance_0())).toString_0(), self, $!jf_CLEAR_RUNNABLE);
        self.setUsedRunnable_1(JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0());
    }
    method update_0() {
        {;
            my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringMaker.append_1($!jf_stringUtil.toString_1($!jf_openGlReadydisplayable));
            if ((JR.c('org::allbinary::game::layer::SWTUtil').jsget_isSWT && (!$features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)))) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringMaker.append_1($commonSeps.jf_SPACE).append_1(JR.c('org::allbinary::game::layer::SWTUtil').jsget_SWT).append_1($commonSeps.jf_SPACE).append_1($!jf_RUNNABLE).append_1($!jf_stringUtil.toString_1(JR.c('org::allbinary::thread::NullRunnable').getInstance_0())).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                self.setUsedRunnable_1(JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0());
            } elsif (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringMaker.append_1($commonSeps.jf_SPACE).append_1(JR.c('org::allbinary::graphics::GraphicsStrings').getInstance_0().jf_HTML).append_1($commonSeps.jf_SPACE).append_1($!jf_RUNNABLE).append_1($!jf_stringUtil.toString_1($!jf_runnable)).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                self.setUsedRunnable_1($!jf_runnable);
            } elsif (((JR.instanceOf($!jf_openGlReadydisplayable, JR.c('org::allbinary::game::displayable::canvas::DemoCanvas')) || JR.instanceOf($!jf_openGlReadydisplayable, JR.c('org::allbinary::game::displayable::canvas::AllBinaryGameCanvas'))) || $features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL))) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringMaker.append_1($commonSeps.jf_SPACE).append_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL.toString_0()).append_1($commonSeps.jf_SPACE).append_1($!jf_RUNNABLE).append_1($!jf_stringUtil.toString_1($!jf_runnable)).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                self.setUsedRunnable_1($!jf_runnable);
            } else {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringMaker.append_1($!jf_RUNNABLE).append_1($!jf_stringUtil.toString_1(JR.c('org::allbinary::thread::NullRunnable').getInstance_0())).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                self.setUsedRunnable_1(JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0());
            }
        }
    }
    method getDisplayable_0() {
        return $!jf_displayable;
    }
    method getUsedRunnable_0() {
        return $!jf_usedRunnable;
    }
    method setUsedRunnable_1($usedRunnable is copy) {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_RUNNABLE).append_1($!jf_stringUtil.toString_1($!jf_runnable)).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON_SEP).append_1($!jf_stringUtil.toString_1($usedRunnable)).toString_0(), self, $!jf_SET_USED_RUNNABLE);
        $!jf_usedRunnable = $usedRunnable;
    }
}


JR.register('org::allbinary::graphics::opengles::CurrentDisplayableFactory', org::allbinary::graphics::opengles::CurrentDisplayableFactory);

