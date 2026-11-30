# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::color::ColorChangeListener;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_HighScoresPaintable;

class org::allbinary::game::score::HighScoresPaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::color::ColorChangeListener does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_highScores is rw = Any;
    has $.jf_anchor is rw = 0;
    has $.jf_charHeight is rw = 0;

    submethod TWEAK() { $jci_HighScoresPaintable or org::allbinary::game::score::HighScoresPaintable.jclinit; }

    method jclinit() {
        return if $jci_HighScoresPaintable;
        $jci_HighScoresPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_HighScoresPaintable() {
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        $!jf_highScores = JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0();
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_HighScoresPaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_HighScoresPaintable();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_charHeight = $font.getHeight_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method onEvent_1($eventObject is copy) {
        my $colorChangeEvent = $eventObject;
        $!jf_basicColor = $colorChangeEvent.getBasicColorP_0();
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $width = $!jf_displayInfoSingleton.getLastWidth_0();
        my $height = $!jf_displayInfoSingleton.getLastHeight_0();
        $graphics.setColor_1(self.getBasicColorP_0().intValue_0());
        my $heading = $!jf_highScores.getHeading_0();
        my $topScoresWidth = (JR.shr($graphics.getFont_0().stringWidth_1($heading), 1));
        my $charHeight = $!jf_charHeight;
        $graphics.drawString_4($heading, JR.i32((JR.shr($width, 1)) - $topScoresWidth), $charHeight, $!jf_anchor);
        $graphics.drawString_4($!jf_highScores.getColumnOneHeading_0(), 10, JR.i32($charHeight * 3), $!jf_anchor);
        my $columnTwoHeading = $!jf_highScores.getColumnTwoHeading_0();
        my $columnTwoHeadingWidth = $graphics.getFont_0().stringWidth_1($columnTwoHeading);
        $graphics.drawString_4($columnTwoHeading, JR.i32(JR.i32($width - 10) - $columnTwoHeadingWidth), JR.i32($charHeight * 3), $!jf_anchor);
        my $index = 4;
        my $largestSecondColumnWidth = $columnTwoHeadingWidth;
        my $list = $!jf_highScores.getList_0();
        my $size = $list.size_0();
        my $vectorIndex = 0;
        my $highScore = Any;
        while ((($vectorIndex < $size) && (JR.i32($charHeight * $index) < JR.i32($height - (JR.i32($charHeight * 2)))))) {
            $highScore = $list.jf_objectArray[$vectorIndex];
            my $nextScoreWidth = $graphics.getFont_0().stringWidth_1($highScore.getScoreString_0());
            if (($nextScoreWidth > $largestSecondColumnWidth)) {
                $largestSecondColumnWidth = $nextScoreWidth;
            }
            JR.inc('INT', $vectorIndex, 1);
        }
        $vectorIndex = 0;
        while ((($vectorIndex < $size) && (JR.i32($charHeight * $index) < JR.i32($height - (JR.i32($charHeight * 2)))))) {
            $highScore = $list.jf_objectArray[$vectorIndex];
            $graphics.drawString_4($highScore.getName_0(), 10, JR.i32($charHeight * $index), $!jf_anchor);
            $graphics.drawString_4($highScore.getScoreString_0(), JR.i32(JR.i32($width - 10) - $largestSecondColumnWidth), JR.i32($charHeight * $index), $!jf_anchor);
            JR.inc('INT', $index, 1);
            JR.inc('INT', $vectorIndex, 1);
        }
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method setHighScores_1($highScores is copy) {
        $!jf_highScores = $highScores;
    }
}


JR.register('org::allbinary::game::score::HighScoresPaintable', org::allbinary::game::score::HighScoresPaintable);

