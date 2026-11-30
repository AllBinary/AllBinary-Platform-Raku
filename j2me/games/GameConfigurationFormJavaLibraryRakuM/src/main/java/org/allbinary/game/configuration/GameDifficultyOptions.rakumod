# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::screen::CommandForm;
my $jci_GameDifficultyOptions;

class org::allbinary::game::configuration::GameDifficultyOptions is org::allbinary::graphics::displayable::screen::CommandForm {
    has $.jf_meUtil is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_GameDifficultyOptions or org::allbinary::game::configuration::GameDifficultyOptions.jclinit; }

    method jclinit() {
        return if $jci_GameDifficultyOptions;
        $jci_GameDifficultyOptions = True;
        org::allbinary::graphics::displayable::screen::CommandForm.jclinit;
    }

    method initFields_GameDifficultyOptions() {
        $!jf_meUtil = JR.c('org::allbinary::MIDPUtil').getInstance_0();
        self;
    }
    method jinit_GameDifficultyOptions_5($commandListener is copy, $title is copy, $list is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CommandForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        self.initFields_GameDifficultyOptions();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_list = $list;
        self.update_0();
        self.initCommands_1($commandListener);
        my $gameDifficultyFactory = JR.c('org::allbinary::game::configuration::persistance::GameDifficultyFactory').getInstance_0();
        self.setSelectedId_1($gameDifficultyFactory.getLevel_0());
        self;
    }
    method open_0() {
        self.org::allbinary::graphics::displayable::screen::CommandForm::open_0();
    }
    method close_0() {
        self.org::allbinary::graphics::displayable::screen::CommandForm::close_0();
        self.save_0();
    }
    method save_0() {
        my $gameDifficultyFactory = JR.c('org::allbinary::game::configuration::persistance::GameDifficultyFactory').getInstance_0();
        $gameDifficultyFactory.setLevel_1(self.getSelectedId_0());
    }
    method initCommands_1($cmdListener is copy) {
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        self.removeAllCommands_0();
        self.addCommand_1($gameCommandsFactory.jf_CLOSE_AND_SHOW_GAME_CANVAS);
        self.setCommandListener_1($cmdListener);
    }
    method update_0() {
        self.deleteAll_0();
        self.add_3($!jf_list, 'Difficulty', JR.c('javax::microedition::lcdui::Choice_jstatics').jsget_EXCLUSIVE);
        self.org::allbinary::graphics::displayable::screen::CommandForm::update_0();
    }
    method add_3($list is copy, $name is copy, $option is copy) {
        my $choiceGroup = self.getChoiceGroup_3($list, $name, $option);
        if (($list.size_0() > 0)) {
            $choiceGroup.setSelectedIndex_2(0, True);
        }
        $!jf_meUtil.appendItem_2(self, $choiceGroup);
    }
    method getChoiceGroup_3($list is copy, $name is copy, $option is copy) {
        my $METHOD_NAME = 'addChoiceGroup';
        my $NAME = 'Adding Choice: ';
        my $choiceGroup = JR.c('javax::microedition::lcdui::ChoiceGroup').new.jinit_ChoiceGroup_4($name, $option, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0(), JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE_ARRAY);
        my $size = $list.size_0();
        my $anyType = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $anyType = $list.jf_objectArray[$index];
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($NAME).append_1($anyType.toString_0()).toString_0(), self, $METHOD_NAME);
            $choiceGroup.append_2($anyType.toString_0(), JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE);
        }
        }
        return $choiceGroup;
    }
    method setSelectedId_1($id is copy) {
        my $choiceGroup = self.get_1(0);
        $choiceGroup.setSelectedIndex_2($id, True);
    }
    method getSelectedId_0() {
        my $choiceGroup = self.get_1(0);
        return $choiceGroup.getSelectedIndex_0();
    }
    method getSelectedText_0() {
        my $choiceGroup = self.get_1(0);
        my $value = JR.c('java::lang::Integer').valueOf_1($choiceGroup.getString_1($choiceGroup.getSelectedIndex_0())).intValue_0();
        return $value;
    }
}


JR.register('org::allbinary::game::configuration::GameDifficultyOptions', org::allbinary::game::configuration::GameDifficultyOptions);

