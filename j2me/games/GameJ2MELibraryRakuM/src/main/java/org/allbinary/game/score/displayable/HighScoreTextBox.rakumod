# Generated Code Do Not Modify
# package org.allbinary.game.score.displayable
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::CustomTextBox;
my $jci_HighScoreTextBox;

class org::allbinary::game::score::displayable::HighScoreTextBox is org::allbinary::graphics::form::item::CustomTextBox {
    has $.jf_virtualKeyboardEventHandler is rw = Any;
    has $.jf_highScoreUtil is rw = Any;
    has $.jf_pleaseWait is rw = Any;
    has $.jf_paintable is rw = Any;
    has $.jf_submitted is rw = False;

    submethod TWEAK() { $jci_HighScoreTextBox or org::allbinary::game::score::displayable::HighScoreTextBox.jclinit; }

    method jclinit() {
        return if $jci_HighScoreTextBox;
        $jci_HighScoreTextBox = True;
        org::allbinary::graphics::form::item::CustomTextBox.jclinit;
    }

    method initFields_HighScoreTextBox() {
        $!jf_virtualKeyboardEventHandler = JR.c('org::allbinary::input::event::VirtualKeyboardEventHandler').getInstance_0();
        $!jf_pleaseWait = JR.c('org::allbinary::graphics::paint::SimpleTextPaintable').new.jinit_SimpleTextPaintable_2(self.jf_commonStrings.jf_PLEASE_WAIT, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        $!jf_paintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_submitted = False;
        self;
    }
    method jinit_HighScoreTextBox_9($highScoresFactoryInterface is copy, $highScoresHelper is copy, $abeClientInformation is copy, $gameInfo is copy, $cmdListener is copy, $name is copy, $highScore is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CustomTextBox_8($cmdListener, 'New High Score Enter Name:', $name, 12, JR.c('javax::microedition::lcdui::TextField').jsget_ANY, JR.c('javax::microedition::lcdui::Font').getDefaultFont_0(), $backgrounBasicColor, $foregroundBasicColor);
        self.initFields_HighScoreTextBox();
        $!jf_highScoreUtil = JR.c('org::allbinary::game::score::displayable::HighScoreUtil').new.jinit_HighScoreUtil_7($highScoresFactoryInterface, $highScoresHelper, $abeClientInformation, $gameInfo, $cmdListener, $name, $highScore);
        my $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
        if ($operatingSystemInterface.isOverScan_0()) {
            my $username = JR.c('org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory').getInstance_0().getUserName_0();
            self.getTextFieldItem_0().setString_1($username);
        }
        self;
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        JR.c('org::allbinary::PostGameCommandFactory').getInstance_0().addCommands_1(self);
        self.addCommand_1(JR.c('org::allbinary::game::score::displayable::HighScoreUtil').jsget_SUBMIT_TEXTBOX_COMMAND);
        self.setCommandListener_1($cmdListener);
    }
    method open_0() {
        $!jf_virtualKeyboardEventHandler.open_0();
        $!jf_paintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        self.org::allbinary::graphics::form::item::CustomTextBox::open_0();
    }
    method close_0() {
        $!jf_virtualKeyboardEventHandler.close_0();
        $!jf_paintable = $!jf_pleaseWait;
        self.jf_repaintBehavior.onChangeRepaint_1(self);
        self.org::allbinary::graphics::form::item::CustomTextBox::close_0();
        self.removeCommand_1(JR.c('org::allbinary::game::score::displayable::HighScoreUtil').jsget_SUBMIT_TEXTBOX_COMMAND);
        self.update_0();
        if ($!jf_submitted) {
            $!jf_highScoreUtil.saveHighScore_0();
        } else {
        }
        $!jf_paintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        self.jf_repaintBehavior.onChangeRepaint_1(self);
    }
    method update_0() {
        my $name = self.getTextFieldItem_0().getString_0();
        $!jf_highScoreUtil.update_1($name);
        self.org::allbinary::graphics::form::item::CustomTextBox::update_0();
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::graphics::form::item::CustomTextBox::paint_1($graphics);
        $!jf_paintable.paint_1($graphics);
    }
    method saveHighScore_0() {
        $!jf_highScoreUtil.saveHighScore_0();
    }
    method submit_0() {
        $!jf_highScoreUtil.submit_1(self);
    }
}


JR.register('org::allbinary::game::score::displayable::HighScoreTextBox', org::allbinary::game::score::displayable::HighScoreTextBox);

