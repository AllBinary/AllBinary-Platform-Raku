# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresCanvasInputProcessor;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_HighScoresCanvasLevelChangeInputProcessor;

class org::allbinary::game::score::HighScoresCanvasLevelChangeInputProcessor is org::allbinary::game::score::HighScoresCanvasInputProcessor does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_INSTRUCTIONS is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_anchor is rw = 0;
    has $.jf_fontHeight is rw = 0;

    submethod TWEAK() { $jci_HighScoresCanvasLevelChangeInputProcessor or org::allbinary::game::score::HighScoresCanvasLevelChangeInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_HighScoresCanvasLevelChangeInputProcessor;
        $jci_HighScoresCanvasLevelChangeInputProcessor = True;
        org::allbinary::game::score::HighScoresCanvasInputProcessor.jclinit;
    }

    method initFields_HighScoresCanvasLevelChangeInputProcessor() {
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_INSTRUCTIONS = '(Right = Next Track, Left = Previous Track)';
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        $!jf_fontHeight = 0;
        self;
    }
    method jinit_HighScoresCanvasLevelChangeInputProcessor_1($highScoresCanvas is copy) {
        self.jinit_HighScoresCanvasInputProcessor_1($highScoresCanvas);
        self.initFields_HighScoresCanvasLevelChangeInputProcessor();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = $font.getHeight_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method open_0() {
        JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().addListener_1(self);
    }
    method close_0() {
        JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().removeListener_1(self);
    }
    method update_0() {
        my $list = self.getGameKeyEventList_0();
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $anyType = $list.jf_objectArray[$index];
            my $key = JR.c('org::allbinary::game::input::event::GameKeyEventUtil').getKey_1($anyType);
            if ((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT))) {
                self.getHighScoresCanvas_0().getGameInfo_0().nextGameLevel_0();
            } elsif ((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT))) {
                self.getHighScoresCanvas_0().getGameInfo_0().previousGameLevel_0();
            }
            self.getHighScoresCanvas_0().executeUpdate_0();
        }
        }
        $list.clear_0();
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $width = $!jf_displayInfoSingleton.getLastWidth_0();
        my $topScoresWidth = (JR.shr($graphics.getFont_0().stringWidth_1($!jf_INSTRUCTIONS), 1));
        $graphics.drawString_4($!jf_INSTRUCTIONS, JR.i32((JR.shr($width, 1)) - $topScoresWidth), JR.i32($!jf_fontHeight * 2), $!jf_anchor);
    }
}


JR.register('org::allbinary::game::score::HighScoresCanvasLevelChangeInputProcessor', org::allbinary::game::score::HighScoresCanvasLevelChangeInputProcessor);

