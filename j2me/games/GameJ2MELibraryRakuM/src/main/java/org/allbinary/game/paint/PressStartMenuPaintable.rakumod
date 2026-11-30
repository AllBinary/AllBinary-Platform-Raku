# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_PressStartMenuPaintable;

class org::allbinary::game::paint::PressStartMenuPaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfo is rw = Any;
    has $.jf_PRESS_START is rw = Any;
    has $.jf_KEY_START is rw = Any;
    has $.jf_MENU_START is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_startString is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_flash is rw = False;
    has $.jf_anchor is rw = 0;
    has $.jf_beginWidth is rw = 0;
    has $.jf_line is rw = 0;

    submethod TWEAK() { $jci_PressStartMenuPaintable or org::allbinary::game::paint::PressStartMenuPaintable.jclinit; }

    method jclinit() {
        return if $jci_PressStartMenuPaintable;
        $jci_PressStartMenuPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_PressStartMenuPaintable() {
        $!jf_displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_PRESS_START = 'Press Screen To Start';
        $!jf_KEY_START = 'Press or Click F2 To Begin';
        $!jf_MENU_START = 'Press Start From The Menu To Begin';
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_startString = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1100);
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_PressStartMenuPaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_PressStartMenuPaintable();
        if (JR.c('org::allbinary::input::motion::button::TouchScreenFactory').getInstance_0().isTouch_0()) {
            $!jf_startString = $!jf_PRESS_START;
        } elsif (JR.c('org::allbinary::AppletUtil').isAppletLoader_1(self)) {
            $!jf_startString = $!jf_KEY_START;
        } else {
            $!jf_startString = $!jf_MENU_START;
        }
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_beginWidth = (JR.shr($graphics.getFont_0().stringWidth_1($!jf_startString), 1));
        $!jf_line = JR.i32((JR.i32(4 * JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font))) + (JR.shr($font.getHeight_0(), 1)));
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paint_1($graphics is copy) {
        if ($!jf_timeDelayHelper.isTimeTNT_0()) {
            if (self.isFlash_0()) {
                self.setFlash_1(False);
            } else {
                self.setFlash_1(True);
            }
        }
        if (self.isFlash_0()) {
            $!jf_myFontProcessor.process_1($graphics);
            $graphics.drawString_4($!jf_startString, JR.i32($!jf_displayInfo.getLastHalfWidth_0() - $!jf_beginWidth), JR.i32($!jf_displayInfo.getLastHeight_0() - $!jf_line), $!jf_anchor);
        }
    }
    method setFlash_1($flash is copy) {
        $!jf_flash = $flash;
    }
    method isFlash_0() {
        return $!jf_flash;
    }
}


JR.register('org::allbinary::game::paint::PressStartMenuPaintable', org::allbinary::game::paint::PressStartMenuPaintable);

