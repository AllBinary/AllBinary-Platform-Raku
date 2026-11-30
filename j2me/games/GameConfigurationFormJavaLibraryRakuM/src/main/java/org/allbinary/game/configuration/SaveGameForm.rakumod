# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::screen::CommandForm;
my $jci_SaveGameForm;
my $jsf_SaveGameForm__FORM = Any;

class org::allbinary::game::configuration::SaveGameForm is org::allbinary::graphics::displayable::screen::CommandForm {
    has $.jf_meUtil is rw = Any;

    submethod TWEAK() { $jci_SaveGameForm or org::allbinary::game::configuration::SaveGameForm.jclinit; }

    method jclinit() {
        return if $jci_SaveGameForm;
        $jci_SaveGameForm = True;
        org::allbinary::graphics::displayable::screen::CommandForm.jclinit;
        $jsf_SaveGameForm__FORM = JR.c('org::allbinary::graphics::displayable::screen::CommandForm').getNullCommandForm_0();
    }
    method jsget_FORM() is rw { $jci_SaveGameForm or org::allbinary::game::configuration::SaveGameForm.jclinit; $jsf_SaveGameForm__FORM }

    method initFields_SaveGameForm() {
        $!jf_meUtil = JR.c('org::allbinary::MIDPUtil').getInstance_0();
        self;
    }
    method createForm_4($commandListener is copy, $title is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        $jci_SaveGameForm or org::allbinary::game::configuration::SaveGameForm.jclinit;
        $jsf_SaveGameForm__FORM = JR.c('org::allbinary::game::configuration::SaveGameForm').new.jinit_SaveGameForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        return $jsf_SaveGameForm__FORM;
    }
    method getInstance_0() {
        $jci_SaveGameForm or org::allbinary::game::configuration::SaveGameForm.jclinit;
        return $jsf_SaveGameForm__FORM;
    }
    method jinit_SaveGameForm_4($commandListener is copy, $title is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CommandForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        self.initFields_SaveGameForm();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        my $timeString = JR.c('java::lang::Long').toString_1(JR.c('org::allbinary::logic::ABSystemWrapper').getInstance_0().currentTimeMillis_0());
        $!jf_meUtil.appendItem_2(self, JR.c('javax::microedition::lcdui::TextField').new.jinit_TextField_4('Name: ', $timeString, 30, JR.c('javax::microedition::lcdui::TextField').jsget_ANY));
        self.initCommands_1($commandListener);
        self;
    }
    method initCommands_1($cmdListener is copy) {
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        self.removeAllCommands_0();
        self.addCommand_1($gameCommandsFactory.jf_SAVE);
        self.addCommand_1($gameCommandsFactory.jf_CLOSE_AND_SHOW_GAME_CANVAS);
        self.setCommandListener_1($cmdListener);
    }
}


JR.register('org::allbinary::game::configuration::SaveGameForm', org::allbinary::game::configuration::SaveGameForm);

