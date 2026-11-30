# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
my $jci_PositionWidget;

class org::allbinary::game::layer::hud::basic::PositionWidget is org::allbinary::game::graphics::hud::BasicHud {
    has $.jf_position is rw = 0;
    has $.jf_positionString is rw = Any;

    submethod TWEAK() { $jci_PositionWidget or org::allbinary::game::layer::hud::basic::PositionWidget.jclinit; }

    method jclinit() {
        return if $jci_PositionWidget;
        $jci_PositionWidget = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
    }

    method initFields_PositionWidget() {
        $!jf_positionString = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_PositionWidget_4($position is copy, $location is copy, $direction is copy, $basicColor is copy) {
        self.jinit_BasicHud_4($location, $direction, 2, $basicColor);
        self.initFields_PositionWidget();
        self.jf_updateMaxHeight = 10;
        self.jf_updateMaxWidth = 40;
        self;
    }
    method get_0() {
        return $!jf_position;
    }
    method set_1($position is copy) {
        $!jf_position = $position;
        $!jf_positionString = JR.c('org::allbinary::game::layer::hud::basic::PositionWidget').toString_1(self.get_0());
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::paintString_2($graphics, $!jf_positionString);
    }
    method toString_1($position is copy) {
        $jci_PositionWidget or org::allbinary::game::layer::hud::basic::PositionWidget.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('java::lang::Integer').toString_1($position));
        if (($position == 1)) {
            $stringBuffer.append_1('st');
        } elsif (($position == 2)) {
            $stringBuffer.append_1('nd');
        } elsif (($position == 3)) {
            $stringBuffer.append_1('rd');
        } else {
            $stringBuffer.append_1('th');
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::layer::hud::basic::PositionWidget', org::allbinary::game::layer::hud::basic::PositionWidget);

