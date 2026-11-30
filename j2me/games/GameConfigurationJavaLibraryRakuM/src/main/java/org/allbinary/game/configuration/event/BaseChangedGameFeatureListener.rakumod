# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::event::GameFeatureListenerInterface;
my $jci_BaseChangedGameFeatureListener;

class org::allbinary::game::configuration::event::BaseChangedGameFeatureListener is java::lang::Object does org::allbinary::game::configuration::event::GameFeatureListenerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameFeatureUtil is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_changed is rw = False;

    submethod TWEAK() { $jci_BaseChangedGameFeatureListener or org::allbinary::game::configuration::event::BaseChangedGameFeatureListener.jclinit; }

    method jclinit() {
        return if $jci_BaseChangedGameFeatureListener;
        $jci_BaseChangedGameFeatureListener = True;
    }

    method initFields_BaseChangedGameFeatureListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameFeatureUtil = JR.c('org::allbinary::game::configuration::feature::GameFeatureUtil').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_changed = True;
        self;
    }

    method jinit_BaseChangedGameFeatureListener_0() {
        self.jinit_Object_0();
        self.initFields_BaseChangedGameFeatureListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED, self);
    }
    method onGameFeatureChange_1($gameFeatureEvent is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_gameFeatureUtil.jf_GAME_FEATURE_CHANGED).append_1($gameFeatureEvent.getWhatChanged_0()).toString_0(), self, $!jf_gameFeatureUtil.jf_ON_GAME_FEATURE_CHANGE);
        $!jf_list.add_1($gameFeatureEvent.getGameOption_0());
        self.setChanged_1(True);
    }
    method add_1($gameFeature is copy) {
        $!jf_list.add_1($gameFeature);
    }
    method remove_1($gameFeature is copy) {
        $!jf_list.remove_1($gameFeature);
    }
    method setChanged_1($initialized is copy) {
        $!jf_changed = $initialized;
        if ((!self.isChanged_0())) {
            $!jf_list.clear_0();
        }
    }
    method isChangedFeature_1($gameFeature is copy) {
        my $isChanged = $!jf_list.contains_1($gameFeature);
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('GameFeature: ');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($gameFeature));
        $stringBuffer.append_1(' isFeature: ');
        $stringBuffer.appendboolean_1(JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1($gameFeature));
        $stringBuffer.append_1(' isChanged: ');
        $stringBuffer.appendboolean_1($isChanged);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'isChanged');
        return $isChanged;
    }
    method isChanged_0() {
        return $!jf_changed;
    }
}


JR.register('org::allbinary::game::configuration::event::BaseChangedGameFeatureListener', org::allbinary::game::configuration::event::BaseChangedGameFeatureListener);

