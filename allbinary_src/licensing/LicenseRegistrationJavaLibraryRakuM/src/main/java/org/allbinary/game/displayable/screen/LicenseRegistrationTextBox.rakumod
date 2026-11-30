# Generated Code Do Not Modify
# package org.allbinary.game.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::CustomTextBox;
my $jci_LicenseRegistrationTextBox;
my $jsf_LicenseRegistrationTextBox__DISPLAY_COMMAND = Any;
my $jsf_LicenseRegistrationTextBox__SUBMIT_COMMAND = Any;

class org::allbinary::game::displayable::screen::LicenseRegistrationTextBox is org::allbinary::graphics::form::item::CustomTextBox {
    has $.jf_logUtil is rw = Any;
    has $.jf_pleaseWaitPaintable is rw = Any;
    has $.jf_paintable is rw = Any;

    submethod TWEAK() { $jci_LicenseRegistrationTextBox or org::allbinary::game::displayable::screen::LicenseRegistrationTextBox.jclinit; }

    method jclinit() {
        return if $jci_LicenseRegistrationTextBox;
        $jci_LicenseRegistrationTextBox = True;
        org::allbinary::graphics::form::item::CustomTextBox.jclinit;
        $jsf_LicenseRegistrationTextBox__DISPLAY_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Register', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 3);
        $jsf_LicenseRegistrationTextBox__SUBMIT_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Submit', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 3);
    }
    method jsget_DISPLAY_COMMAND() is rw { $jci_LicenseRegistrationTextBox or org::allbinary::game::displayable::screen::LicenseRegistrationTextBox.jclinit; $jsf_LicenseRegistrationTextBox__DISPLAY_COMMAND }
    method jsget_SUBMIT_COMMAND() is rw { $jci_LicenseRegistrationTextBox or org::allbinary::game::displayable::screen::LicenseRegistrationTextBox.jclinit; $jsf_LicenseRegistrationTextBox__SUBMIT_COMMAND }

    method initFields_LicenseRegistrationTextBox() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_pleaseWaitPaintable = JR.c('org::allbinary::graphics::paint::SimpleTextPaintable').new.jinit_SimpleTextPaintable_2(self.jf_commonStrings.jf_PLEASE_WAIT, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        $!jf_paintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        self;
    }
    method jinit_LicenseRegistrationTextBox_3($cmdListener is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CustomTextBox_8($cmdListener, 'Enter Registration Code:', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, 60, JR.c('javax::microedition::lcdui::TextField').jsget_ANY, JR.c('javax::microedition::lcdui::Font').getDefaultFont_0(), $backgrounBasicColor, $foregroundBasicColor);
        self.initFields_LicenseRegistrationTextBox();
        self;
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        self.addCommand_1(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_CLOSE_AND_SHOW_GAME_CANVAS);
        self.addCommand_1(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_TOGGLE_KEYBOARD);
        self.addCommand_1($jsf_LicenseRegistrationTextBox__SUBMIT_COMMAND);
        self.setCommandListener_1($cmdListener);
    }
    method open_0() {
        {
            my $virtualKeyboardEventHandler = JR.c('org::allbinary::input::event::VirtualKeyboardEventHandler').getInstance_0();
            $virtualKeyboardEventHandler.fireEvent_1($virtualKeyboardEventHandler.jf_SHOW_EVENT);
            CATCH { default {
                my $jcaughtN84880 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84880, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84880;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'open', $e);
                } else {
                    JR.throw($jcaughtN84880);
                }
            } }
        }
        self.org::allbinary::graphics::form::item::CustomTextBox::open_0();
        $!jf_paintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        self.repaint_0();
    }
    method close_0() {
        {
            my $virtualKeyboardEventHandler = JR.c('org::allbinary::input::event::VirtualKeyboardEventHandler').getInstance_0();
            $virtualKeyboardEventHandler.fireEvent_1($virtualKeyboardEventHandler.jf_HIDE_EVENT);
            CATCH { default {
                my $jcaughtN85152 = JR.caught($_);
                if (JR.instanceOf($jcaughtN85152, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN85152;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'open', $e);
                } else {
                    JR.throw($jcaughtN85152);
                }
            } }
        }
        $!jf_paintable = $!jf_pleaseWaitPaintable;
        self.repaint_0();
        self.org::allbinary::graphics::form::item::CustomTextBox::close_0();
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::graphics::form::item::CustomTextBox::paint_1($graphics);
        $!jf_paintable.paint_1($graphics);
    }
    method submit_0() {
        my $commandListener = self.getCustomCommandListener_0();
        $commandListener.commandAction_2($jsf_LicenseRegistrationTextBox__SUBMIT_COMMAND, self);
    }
}


JR.register('org::allbinary::game::displayable::screen::LicenseRegistrationTextBox', org::allbinary::game::displayable::screen::LicenseRegistrationTextBox);

