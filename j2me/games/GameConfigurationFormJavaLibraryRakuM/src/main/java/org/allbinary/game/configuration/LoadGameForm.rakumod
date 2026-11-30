# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::screen::CommandForm;
my $jci_LoadGameForm;

class org::allbinary::game::configuration::LoadGameForm is org::allbinary::graphics::displayable::screen::CommandForm {
    has $.jf_meUtil is rw = Any;
    has $.jf_areChoices is rw = False;

    submethod TWEAK() { $jci_LoadGameForm or org::allbinary::game::configuration::LoadGameForm.jclinit; }

    method jclinit() {
        return if $jci_LoadGameForm;
        $jci_LoadGameForm = True;
        org::allbinary::graphics::displayable::screen::CommandForm.jclinit;
    }

    method initFields_LoadGameForm() {
        $!jf_meUtil = JR.c('org::allbinary::MIDPUtil').getInstance_0();
        self;
    }
    method jinit_LoadGameForm_4($commandListener is copy, $title is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CommandForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        self.initFields_LoadGameForm();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        self.update_0();
        self.initCommands_1($commandListener);
        self;
    }
    method initCommands_1($cmdListener is copy) {
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        self.removeAllCommands_0();
        self.addCommand_1($gameCommandsFactory.jf_LOAD_FILE);
        self.addCommand_1($gameCommandsFactory.jf_DELETE_FILE);
        self.addCommand_1($gameCommandsFactory.jf_CLOSE_AND_SHOW_GAME_CANVAS);
        self.setCommandListener_1($cmdListener);
    }
    method update_0() {
        my $list = JR.c('org::allbinary::game::configuration::persistance::GamePersistanceSingleton').getInstance_0().getIds_0();
        self.deleteAll_0();
        if (($list.size_0() > 0)) {
            self.add_3($list, 'Select A Saved Game', JR.c('javax::microedition::lcdui::Choice_jstatics').jsget_EXCLUSIVE);
            $!jf_areChoices = True;
        } else {
            $!jf_meUtil.appendItem_2(self, JR.c('javax::microedition::lcdui::StringItem').new.jinit_StringItem_3('No Saved Games', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Item').jsget_PLAIN));
            $!jf_areChoices = False;
        }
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
        my $METHOD_NAME = 'getChoiceGroup';
        my $ADDING_CHOICE = 'Adding Choice: ';
        my $choiceGroup = JR.c('javax::microedition::lcdui::ChoiceGroup').new.jinit_ChoiceGroup_4($name, $option, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0(), JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE_ARRAY);
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $anyType = $list.jf_objectArray[$index];
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($ADDING_CHOICE).append_1($anyType.toString_0()).toString_0(), self, $METHOD_NAME);
            $choiceGroup.append_2($anyType.toString_0(), JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE);
        }
        }
        return $choiceGroup;
    }
    method getSelectedId_0() {
        if ($!jf_areChoices) {
            my $choiceGroup = self.get_1(0);
            return $choiceGroup.getSelectedIndex_0();
        } else {
            return JR.i32(-1);
        }
    }
    method getSelectedText_0() {
        if ($!jf_areChoices) {
            my $choiceGroup = self.get_1(0);
            my $value = JR.c('java::lang::Integer').valueOf_1($choiceGroup.getString_1($choiceGroup.getSelectedIndex_0())).intValue_0();
            return $value;
        } else {
            return JR.i32(-1);
        }
    }
}


JR.register('org::allbinary::game::configuration::LoadGameForm', org::allbinary::game::configuration::LoadGameForm);

