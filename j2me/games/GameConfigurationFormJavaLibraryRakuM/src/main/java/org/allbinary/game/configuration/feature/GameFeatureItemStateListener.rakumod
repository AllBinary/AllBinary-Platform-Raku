# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::ItemStateListener;
my $jci_GameFeatureItemStateListener;
my $jsf_GameFeatureItemStateListener__toggleList = Any;

class org::allbinary::game::configuration::feature::GameFeatureItemStateListener is java::lang::Object does javax::microedition::lcdui::ItemStateListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameOptionsForm is rw = Any;

    submethod TWEAK() { $jci_GameFeatureItemStateListener or org::allbinary::game::configuration::feature::GameFeatureItemStateListener.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureItemStateListener;
        $jci_GameFeatureItemStateListener = True;
        $jsf_GameFeatureItemStateListener__toggleList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method jsget_toggleList() is rw { $jci_GameFeatureItemStateListener or org::allbinary::game::configuration::feature::GameFeatureItemStateListener.jclinit; $jsf_GameFeatureItemStateListener__toggleList }

    method initFields_GameFeatureItemStateListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GameFeatureItemStateListener_1($gameOptionsForm is copy) {
        self.jinit_Object_0();
        self.initFields_GameFeatureItemStateListener();
        $!jf_gameOptionsForm = $gameOptionsForm;
        my $gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
        JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').add_1($gameFeatureFactory.jf_ARTIFICIAL_INTELLEGENCE_PROCESSOR);
        JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').add_1($gameFeatureFactory.jf_COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
        JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').add_1($gameFeatureFactory.jf_DAMAGE_FLOATERS);
        JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').add_1($gameFeatureFactory.jf_DROPPED_ITEMS);
        JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').add_1($gameFeatureFactory.jf_GAME_INPUT_LAYER_PROCESSOR);
        JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').add_1($gameFeatureFactory.jf_HEALTH_BARS);
        JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').add_1($gameFeatureFactory.jf_SOUND);
        JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').add_1($gameFeatureFactory.jf_TICKABLE_LAYER_PROCESSOR);
        self;
    }
    method add_1($gameFeature is copy) {
        $jci_GameFeatureItemStateListener or org::allbinary::game::configuration::feature::GameFeatureItemStateListener.jclinit;
        if ((!$jsf_GameFeatureItemStateListener__toggleList.contains_1($gameFeature))) {
            $jsf_GameFeatureItemStateListener__toggleList.add_1($gameFeature);
        }
    }
    method itemStateChanged_1($item is copy) {
        {
            my $itemLabel = $item.getLabel_0();
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ITEM_LABEL).append_1($itemLabel).toString_0(), self, 'itemStateChanged');
            if (JR.instanceOf($item, JR.c('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                JR.c('org::allbinary::game::configuration::GameConfigurationUtil').getInstance_0().change_2($!jf_gameOptionsForm, $item);
            } elsif (JR.instanceOf($item, JR.c('javax::microedition::lcdui::ChoiceGroup'))) {
                my $gameFeatureUtil = JR.c('org::allbinary::game::configuration::feature::GameFeatureUtil').getInstance_0();
                if ($gameFeatureUtil.isExclusive_1($itemLabel)) {
                    $gameFeatureUtil.updateExclusiveForChoiceGroup_1($item);
                } else {
                    $gameFeatureUtil.updateMultiple_1($item);
                }
            }
            CATCH { default {
                my $jcaughtN79906 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79906, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79906;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'itemStateChanged', $e);
                } else {
                    JR.throw($jcaughtN79906);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::configuration::feature::GameFeatureItemStateListener', org::allbinary::game::configuration::feature::GameFeatureItemStateListener);

