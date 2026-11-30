# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::ItemCommandListener;
my $jci_GameFeatureItemCommandListener;

class org::allbinary::game::configuration::feature::GameFeatureItemCommandListener is java::lang::Object does javax::microedition::lcdui::ItemCommandListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameOptionsForm is rw = Any;

    submethod TWEAK() { $jci_GameFeatureItemCommandListener or org::allbinary::game::configuration::feature::GameFeatureItemCommandListener.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureItemCommandListener;
        $jci_GameFeatureItemCommandListener = True;
    }

    method initFields_GameFeatureItemCommandListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GameFeatureItemCommandListener_1($gameOptionsForm is copy) {
        self.jinit_Object_0();
        self.initFields_GameFeatureItemCommandListener();
        $!jf_gameOptionsForm = $gameOptionsForm;
        self;
    }
    method commandAction_2($command is copy, $item is copy) {
        {
            my $itemLabel = $item.getLabel_0();
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ITEM_LABEL).append_1($itemLabel).toString_0(), self, JR.c('org::allbinary::midlet::MidletStrings').getInstance_0().jf_COMMAND_ACTION);
            if (JR.instanceOf($item, JR.c('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                JR.c('org::allbinary::game::configuration::GameConfigurationUtil').getInstance_0().change_2($!jf_gameOptionsForm, $item);
            }
            CATCH { default {
                my $jcaughtN76947 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76947, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76947;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::midlet::MidletStrings').getInstance_0().jf_COMMAND_ACTION, $e);
                } else {
                    JR.throw($jcaughtN76947);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::configuration::feature::GameFeatureItemCommandListener', org::allbinary::game::configuration::feature::GameFeatureItemCommandListener);

