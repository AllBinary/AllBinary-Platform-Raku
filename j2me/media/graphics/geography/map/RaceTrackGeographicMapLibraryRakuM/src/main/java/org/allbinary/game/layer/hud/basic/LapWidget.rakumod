# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
my $jci_LapWidget;

class org::allbinary::game::layer::hud::basic::LapWidget is org::allbinary::game::graphics::hud::BasicHud {
    has $.jf_LAP_STR is rw = Any;
    has $.jf_OF_STR is rw = Any;
    has $.jf_string is rw = Any;

    submethod TWEAK() { $jci_LapWidget or org::allbinary::game::layer::hud::basic::LapWidget.jclinit; }

    method jclinit() {
        return if $jci_LapWidget;
        $jci_LapWidget = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
    }

    method initFields_LapWidget() {
        $!jf_LAP_STR = 'Lap ';
        $!jf_OF_STR = ' of ';
        $!jf_string = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_LapWidget_3($location is copy, $direction is copy, $basicColor is copy) {
        self.jinit_BasicHud_4($location, $direction, 2, $basicColor);
        self.initFields_LapWidget();
        self.jf_updateMaxHeight = 15;
        self.jf_updateMaxWidth = 40;
        self;
    }
    method update_1($lapInfo is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($!jf_LAP_STR);
        $stringBuffer.appendint_1($lapInfo.getCurrentLap_0());
        $stringBuffer.append_1($!jf_OF_STR);
        $stringBuffer.appendint_1($lapInfo.getTotalLaps_0());
        $!jf_string = $stringBuffer.toString_0();
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::paintString_2($graphics, $!jf_string);
    }
}


JR.register('org::allbinary::game::layer::hud::basic::LapWidget', org::allbinary::game::layer::hud::basic::LapWidget);

