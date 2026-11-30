# Generated Code Do Not Modify
# package org.allbinary.game.graphics.hud
use v6.d;
need JR;
need java::lang::Object;
my $jci_HudGraphicsPosition;
my $jsf_HudGraphicsPosition__NULL_HUD_GRAPHICS_POSITION = Any;

class org::allbinary::game::graphics::hud::HudGraphicsPosition is java::lang::Object {
    has $.jf_anchor is rw = 0;
    has $.jf_point is rw = Any;

    submethod TWEAK() { $jci_HudGraphicsPosition or org::allbinary::game::graphics::hud::HudGraphicsPosition.jclinit; }

    method jclinit() {
        return if $jci_HudGraphicsPosition;
        $jci_HudGraphicsPosition = True;
        $jsf_HudGraphicsPosition__NULL_HUD_GRAPHICS_POSITION = JR.c('org::allbinary::game::graphics::hud::HudGraphicsPosition').new.jinit_HudGraphicsPosition_2(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 9);
    }
    method jsget_NULL_HUD_GRAPHICS_POSITION() is rw { $jci_HudGraphicsPosition or org::allbinary::game::graphics::hud::HudGraphicsPosition.jclinit; $jsf_HudGraphicsPosition__NULL_HUD_GRAPHICS_POSITION }

    method initFields_HudGraphicsPosition() {
        $!jf_point = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        self;
    }
    method jinit_HudGraphicsPosition_2($point is copy, $anchor is copy) {
        self.jinit_Object_0();
        self.initFields_HudGraphicsPosition();
        self.setAnchor_1($anchor);
        self.setPoint_1($point);
        self;
    }
    method getAnchor_0() {
        return $!jf_anchor;
    }
    method setAnchor_1($anchor is copy) {
        $!jf_anchor = $anchor;
    }
    method getPoint_0() {
        return $!jf_point;
    }
    method setPoint_1($point is copy) {
        $!jf_point = $point;
    }
}


JR.register('org::allbinary::game::graphics::hud::HudGraphicsPosition', org::allbinary::game::graphics::hud::HudGraphicsPosition);

