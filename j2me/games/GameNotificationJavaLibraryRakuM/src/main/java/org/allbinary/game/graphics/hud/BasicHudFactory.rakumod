# Generated Code Do Not Modify
# package org.allbinary.game.graphics.hud
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicHudFactory;
my $jsf_BasicHudFactory__instance = Any;

class org::allbinary::game::graphics::hud::BasicHudFactory is java::lang::Object {
    has $.jf_DIRECTION_EXCEPTION is rw = Any;
    has $.jf_VERTICAL is rw = 0;
    has $.jf_HORIZONTAL is rw = 0;
    has $.jf_BOTTOMLEFT is rw = 0;
    has $.jf_BOTTOMRIGHT is rw = 0;
    has $.jf_TOPLEFT is rw = 0;
    has $.jf_TOPRIGHT is rw = 0;
    has $.jf_BOTTOMCENTER is rw = 0;
    has $.jf_TOPCENTER is rw = 0;
    has $.jf_ABSOLUTE is rw = 0;

    submethod TWEAK() { $jci_BasicHudFactory or org::allbinary::game::graphics::hud::BasicHudFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicHudFactory;
        $jci_BasicHudFactory = True;
        $jsf_BasicHudFactory__instance = JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').new.jinit_BasicHudFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicHudFactory or org::allbinary::game::graphics::hud::BasicHudFactory.jclinit; $jsf_BasicHudFactory__instance }

    method initFields_BasicHudFactory() {
        $!jf_DIRECTION_EXCEPTION = 'Only Horizontal Direction is Allowed Currently';
        $!jf_VERTICAL = 0;
        $!jf_HORIZONTAL = 1;
        $!jf_BOTTOMLEFT = 0;
        $!jf_BOTTOMRIGHT = 1;
        $!jf_TOPLEFT = 2;
        $!jf_TOPRIGHT = 3;
        $!jf_BOTTOMCENTER = 4;
        $!jf_TOPCENTER = 5;
        $!jf_ABSOLUTE = 6;
        self;
    }
    method getInstance_0() {
        $jci_BasicHudFactory or org::allbinary::game::graphics::hud::BasicHudFactory.jclinit;
        return $jsf_BasicHudFactory__instance;
    }
    method jinit_BasicHudFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicHudFactory();
        self;
    }
}


JR.register('org::allbinary::game::graphics::hud::BasicHudFactory', org::allbinary::game::graphics::hud::BasicHudFactory);

