# Generated Code Do Not Modify
# package org.allbinary.game.graphics.hud
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_BasicHud;

class org::allbinary::game::graphics::hud::BasicHud is java::lang::Object does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_canvasStrings is rw = Any;
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_displayInfo is rw = Any;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_location is rw = 0;
    has $.jf_direction is rw = 0;
    has $.jf_bufferZone is rw = 0;
    has $.jf_bufferZoneY is rw = 0;
    has $.jf_hudGraphicsPosition is rw = Any;
    has $.jf_x is rw = 0;
    has $.jf_y is rw = 0;
    has $.jf_basicColor is rw = Any;
    has $.jf_color is rw = 0;
    has $.jf_updateMaxWidth is rw = 0;
    has $.jf_updateMaxHeight is rw = 0;
    has $.jf_offsetY is rw = 0;

    submethod TWEAK() { $jci_BasicHud or org::allbinary::game::graphics::hud::BasicHud.jclinit; }

    method jclinit() {
        return if $jci_BasicHud;
        $jci_BasicHud = True;
    }

    method initFields_BasicHud() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_hudGraphicsPosition = JR.c('org::allbinary::game::graphics::hud::HudGraphicsPosition').jsget_NULL_HUD_GRAPHICS_POSITION;
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK;
        self;
    }
    method jinit_BasicHud_4($location is copy, $direction is copy, $bufferZone is copy, $basicColor is copy) {
        self.jinit_Object_0();
        self.initFields_BasicHud();
        self.setLocation_1($location);
        self.setDirection_1($direction);
        self.setBufferZone_1($bufferZone);
        self.onDisplayChangeEvent_1(JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().jf_displayChangeEvent);
        self.setBasicColorP_1($basicColor);
        $!jf_color = $basicColor.intValue_0();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        {
            $!jf_hudGraphicsPosition = self.getHudGraphicsPositionWH_4($!jf_displayInfo.getLastWidth_0(), $!jf_displayInfo.getLastHeight_0(), $!jf_updateMaxWidth, $!jf_updateMaxHeight);
            $!jf_x = $!jf_hudGraphicsPosition.getPoint_0().getX_0();
            self.setY_1($!jf_hudGraphicsPosition.getPoint_0().getY_0());
            CATCH { default {
                my $jcaughtN71439 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71439, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71439;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $!jf_canvasStrings.jf_ON_DISPLAY_CHANGE_EVENT, $e);
                } else {
                    JR.throw($jcaughtN71439);
                }
            } }
        }
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method getLocation_0() {
        return $!jf_location;
    }
    method getDirection_0() {
        return $!jf_direction;
    }
    method getHudGraphicsPositionWH_4($width is copy, $height is copy, $maxWidth is copy, $maxHeight is copy) {
        my $x = 0;
        my $y = 0;
        my $anchor = 0;
        my $basicHudFactory = JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0();
        if (($basicHudFactory.jf_BOTTOMLEFT == self.getLocation_0())) {
            $x = JR.i32($!jf_bufferZone + 2);
            $y = JR.i32(JR.i32($height - $maxHeight) - $!jf_bufferZone);
            $anchor = JR.bitop('BINARY_AND', JR.c('javax::microedition::lcdui::Graphics').jsget_BOTTOM, JR.c('javax::microedition::lcdui::Graphics').jsget_LEFT);
        } elsif (($basicHudFactory.jf_BOTTOMRIGHT == self.getLocation_0())) {
            $x = JR.i32($width - $maxWidth);
            $y = JR.i32(JR.i32($height - $maxHeight) - $!jf_bufferZone);
            $anchor = JR.bitop('BINARY_AND', JR.c('javax::microedition::lcdui::Graphics').jsget_BOTTOM, JR.c('javax::microedition::lcdui::Graphics').jsget_RIGHT);
        } elsif (($basicHudFactory.jf_TOPLEFT == self.getLocation_0())) {
            $x = JR.i32($!jf_bufferZone + 2);
            $y = $!jf_bufferZoneY;
            $anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        } elsif (($basicHudFactory.jf_TOPRIGHT == self.getLocation_0())) {
            $x = JR.i32($width - $maxWidth);
            $y = $!jf_bufferZoneY;
            $anchor = JR.bitop('BINARY_AND', JR.c('javax::microedition::lcdui::Graphics').jsget_TOP, JR.c('javax::microedition::lcdui::Graphics').jsget_RIGHT);
        } elsif (($basicHudFactory.jf_TOPCENTER == self.getLocation_0())) {
            $x = (JR.idiv((JR.i32($width - $maxWidth)), 2));
            $y = $!jf_bufferZoneY;
            $anchor = (JR.c('javax::microedition::lcdui::Graphics').jsget_TOP +& JR.c('javax::microedition::lcdui::Graphics').jsget_HCENTER);
        } elsif (($basicHudFactory.jf_BOTTOMCENTER == self.getLocation_0())) {
            $x = (JR.idiv((JR.i32($width - $maxWidth)), 2));
            $y = JR.i32(JR.i32($height - $maxHeight) - $!jf_bufferZone);
            $anchor = (JR.c('javax::microedition::lcdui::Graphics').jsget_BOTTOM +& JR.c('javax::microedition::lcdui::Graphics').jsget_HCENTER);
        } elsif (($basicHudFactory.jf_ABSOLUTE == self.getLocation_0())) {
            $x = $maxHeight;
            $y = $maxWidth;
            $anchor = 0;
        }
        return JR.c('org::allbinary::game::graphics::hud::HudGraphicsPosition').new.jinit_HudGraphicsPosition_2(self.getPoint_2($x, $y), $anchor);
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onDisplayChangeEvent_1($displayChangeEvent is copy) {
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method getPoint_2($x is copy, $y is copy) {
        return JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($x, $y);
    }
    method getBufferZone_0() {
        return $!jf_bufferZone;
    }
    method setBufferZone_1($bufferZone is copy) {
        $!jf_bufferZone = $bufferZone;
        if (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
            $!jf_bufferZoneY = $!jf_bufferZone;
        } else {
            $!jf_bufferZoneY = JR.i32($!jf_bufferZone + 5);
        }
    }
    method setLocation_1($location is copy) {
        $!jf_location = $location;
    }
    method setDirection_1($direction is copy) {
        $!jf_direction = $direction;
    }
    method getHudGraphicsPosition_0() {
        return $!jf_hudGraphicsPosition;
    }
    method getColor_0() {
        return $!jf_color;
    }
    method getX_0() {
        return $!jf_x;
    }
    method setX_1($x is copy) {
        $!jf_x = $x;
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method setY_1($y is copy) {
        $!jf_y = $y;
    }
    method getY_0() {
        return $!jf_y;
    }
    method paintSSO_4($graphics is copy, $string is copy, $string2 is copy, $offset is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, self.getBasicColorP_0());
        $graphics.drawString_4($string, $!jf_x, self.getY_0(), $!jf_hudGraphicsPosition.getAnchor_0());
        $graphics.drawString_4($string2, JR.i32($!jf_x + $offset), self.getY_0(), $!jf_hudGraphicsPosition.getAnchor_0());
    }
    method paintSSOO_5($graphics is copy, $string is copy, $string2 is copy, $offset is copy, $offset2 is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $graphics.setColor_1(self.getColor_0());
        $graphics.drawString_4($string, JR.i32($!jf_x + $offset), self.getY_0(), $!jf_hudGraphicsPosition.getAnchor_0());
        $graphics.drawString_4($string2, JR.i32($!jf_x + $offset2), self.getY_0(), $!jf_hudGraphicsPosition.getAnchor_0());
    }
    method paintDXY_9($graphics is copy, $charArray is copy, $offset is copy, $len is copy, $charArray2 is copy, $offset2 is copy, $len2 is copy, $xOffset is copy, $xOffset2 is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, self.getBasicColorP_0());
        my $y = self.getY_0();
        $graphics.drawChars_6($charArray, $offset, $len, JR.i32($!jf_x + $xOffset), $y, $!jf_hudGraphicsPosition.getAnchor_0());
        $graphics.drawChars_6($charArray2, $offset2, $len2, JR.i32($!jf_x + $xOffset2), $y, $!jf_hudGraphicsPosition.getAnchor_0());
    }
    method paintDX_8($graphics is copy, $charArray is copy, $offset is copy, $len is copy, $charArray2 is copy, $offset2 is copy, $len2 is copy, $xOffset is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, self.getBasicColorP_0());
        my $y = self.getY_0();
        $graphics.drawChars_6($charArray, $offset, $len, $!jf_x, $y, $!jf_hudGraphicsPosition.getAnchor_0());
        $graphics.drawChars_6($charArray2, $offset2, $len2, JR.i32($!jf_x + $xOffset), $y, $!jf_hudGraphicsPosition.getAnchor_0());
    }
    method paintOffsetAndLength_4($graphics is copy, $charArray is copy, $offset is copy, $len is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, self.getBasicColorP_0());
        my $y = self.getY_0();
        $graphics.drawChars_6($charArray, $offset, $len, $!jf_x, $y, $!jf_hudGraphicsPosition.getAnchor_0());
    }
    method paintString_2($graphics is copy, $string is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, self.getBasicColorP_0());
        my $y = JR.i32(self.getY_0() + $!jf_offsetY);
        $graphics.drawString_4($string, $!jf_x, $y, $!jf_hudGraphicsPosition.getAnchor_0());
    }
}


JR.register('org::allbinary::game::graphics::hud::BasicHud', org::allbinary::game::graphics::hud::BasicHud);

