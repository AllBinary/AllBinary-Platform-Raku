# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::screen::CommandForm;
my $jci_InGameOptionsForm;
my $jsf_InGameOptionsForm__DISPLAY = Any;
my $jsf_InGameOptionsForm__SAVE = Any;
my $jsf_InGameOptionsForm__DEFAULT = Any;

class org::allbinary::game::configuration::InGameOptionsForm is org::allbinary::graphics::displayable::screen::CommandForm {

    submethod TWEAK() { $jci_InGameOptionsForm or org::allbinary::game::configuration::InGameOptionsForm.jclinit; }

    method jclinit() {
        return if $jci_InGameOptionsForm;
        $jci_InGameOptionsForm = True;
        org::allbinary::graphics::displayable::screen::CommandForm.jclinit;
        $jsf_InGameOptionsForm__DISPLAY = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Options In Game', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $jsf_InGameOptionsForm__SAVE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Save', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $jsf_InGameOptionsForm__DEFAULT = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Default', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
    }
    method jsget_DISPLAY() is rw { $jci_InGameOptionsForm or org::allbinary::game::configuration::InGameOptionsForm.jclinit; $jsf_InGameOptionsForm__DISPLAY }
    method jsget_SAVE() is rw { $jci_InGameOptionsForm or org::allbinary::game::configuration::InGameOptionsForm.jclinit; $jsf_InGameOptionsForm__SAVE }
    method jsget_DEFAULT() is rw { $jci_InGameOptionsForm or org::allbinary::game::configuration::InGameOptionsForm.jclinit; $jsf_InGameOptionsForm__DEFAULT }

    method initFields_InGameOptionsForm() {
        self;
    }
    method jinit_InGameOptionsForm_4($commandListener is copy, $title is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CommandForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        self.initFields_InGameOptionsForm();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        my $gameFeatureFormUtil = JR.c('org::allbinary::game::configuration::feature::GameFeatureFormUtil').getInstance_0();
        $gameFeatureFormUtil.addChoiceGroup_3(self, JR.c('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups').getExclusiveInstance_0().get_0(), JR.c('javax::microedition::lcdui::Choice_jstatics').jsget_EXCLUSIVE);
        $gameFeatureFormUtil.addChoiceGroup_3(self, JR.c('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups').getMultipleInstance_0().get_0(), JR.c('javax::microedition::lcdui::Choice_jstatics').jsget_MULTIPLE);
        self.initCommands_1($commandListener);
        self;
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        self.addCommand_1(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_CLOSE_AND_SHOW_GAME_CANVAS);
        self.addCommand_1($jsf_InGameOptionsForm__DEFAULT);
        self.setCommandListener_1($cmdListener);
    }
}


JR.register('org::allbinary::game::configuration::InGameOptionsForm', org::allbinary::game::configuration::InGameOptionsForm);

