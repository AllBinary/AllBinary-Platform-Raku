# Generated Code Do Not Modify
# package org.allbinary.game.init
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::event::GameInitializedListenerInterface;
my $jci_DefaultGameInitializationListener;

class org::allbinary::game::init::DefaultGameInitializationListener is java::lang::Object does org::allbinary::game::configuration::event::GameInitializedListenerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_swtJOGLProcessor is rw = Any;
    has $.jf_firstTime is rw = False;

    submethod TWEAK() { $jci_DefaultGameInitializationListener or org::allbinary::game::init::DefaultGameInitializationListener.jclinit; }

    method jclinit() {
        return if $jci_DefaultGameInitializationListener;
        $jci_DefaultGameInitializationListener = True;
    }

    method initFields_DefaultGameInitializationListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_swtJOGLProcessor = JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor').getInstance_0();
        $!jf_firstTime = True;
        self;
    }
    method jinit_DefaultGameInitializationListener_0() {
        self.jinit_Object_0();
        self.initFields_DefaultGameInitializationListener();
        my $gameInitializedEventHandler = JR.c('org::allbinary::game::configuration::event::GameInitializedEventHandler').getInstance_0();
        $gameInitializedEventHandler.removeAllListeners_0();
        $gameInitializedEventHandler.addListenerInterface_1(self);
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onGameInitialized_1($gameInitializedEvent is copy) {
        my $ON_GAME_INITIALIZED = 'onGameInitialized';
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, $ON_GAME_INITIALIZED);
            while ((!$!jf_swtJOGLProcessor.isHolderCreated_0())) {
                $!jf_logUtil.putF_3($commonStrings.jf_UPDATE, self, $ON_GAME_INITIALIZED);
                JR.c('java::lang::Thread').sleep_1(20);
            }
            JR.c('org::allbinary::game::resource::FeatureResourceInitializationUtil').getInstance_0().init_1($gameInitializedEvent.getLevel_0());
            if ($!jf_firstTime) {
                $!jf_firstTime = False;
            } else {
                $!jf_swtJOGLProcessor.onSurfaceChanged_0();
            }
            CATCH { default {
                my $jcaughtN77369 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77369, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77369;
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $ON_GAME_INITIALIZED, $e);
                } else {
                    JR.throw($jcaughtN77369);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::init::DefaultGameInitializationListener', org::allbinary::game::init::DefaultGameInitializationListener);

