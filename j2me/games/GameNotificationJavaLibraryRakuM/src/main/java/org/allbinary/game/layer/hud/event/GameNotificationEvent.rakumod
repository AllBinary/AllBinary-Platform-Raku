# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_GameNotificationEvent;

class org::allbinary::game::layer::hud::event::GameNotificationEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_string is rw = Any;
    has $.jf_seconds is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_removeable is rw = Any;

    submethod TWEAK() { $jci_GameNotificationEvent or org::allbinary::game::layer::hud::event::GameNotificationEvent.jclinit; }

    method jclinit() {
        return if $jci_GameNotificationEvent;
        $jci_GameNotificationEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_GameNotificationEvent() {
        $!jf_string = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK;
        self;
    }
    method jinit_GameNotificationEvent_5($anyType is copy, $string is copy, $seconds is copy, $basicColor is copy, $permanent is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_GameNotificationEvent();
        self.setString_1($string);
        $!jf_seconds = $seconds;
        self.setBasicColorP_1($basicColor);
        $!jf_removeable = $permanent;
        self;
    }
    method getString_0() {
        return $!jf_string;
    }
    method getSeconds_0() {
        return $!jf_seconds;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method getPermanent_0() {
        return $!jf_removeable;
    }
    method setString_1($string is copy) {
        $!jf_string = $string;
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
    }
}


JR.register('org::allbinary::game::layer::hud::event::GameNotificationEvent', org::allbinary::game::layer::hud::event::GameNotificationEvent);

