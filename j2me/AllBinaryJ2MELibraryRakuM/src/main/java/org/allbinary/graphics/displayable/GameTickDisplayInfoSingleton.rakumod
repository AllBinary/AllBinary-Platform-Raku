# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameTickDisplayInfoSingleton;
my $jsf_GameTickDisplayInfoSingleton__instance = Any;

class org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton is java::lang::Object {
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_lastWidth is rw = 0;
    has $.jf_lastHeight is rw = 0;
    has $.jf_lastHalfWidth is rw = 0;
    has $.jf_lastHalfHeight is rw = 0;

    submethod TWEAK() { $jci_GameTickDisplayInfoSingleton or org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton.jclinit; }

    method jclinit() {
        return if $jci_GameTickDisplayInfoSingleton;
        $jci_GameTickDisplayInfoSingleton = True;
        $jsf_GameTickDisplayInfoSingleton__instance = JR.c('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton').new.jinit_GameTickDisplayInfoSingleton_0();
    }
    method jsget_instance() is rw { $jci_GameTickDisplayInfoSingleton or org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton.jclinit; $jsf_GameTickDisplayInfoSingleton__instance }

    method initFields_GameTickDisplayInfoSingleton() {
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_lastWidth = $!jf_displayInfoSingleton.getLastWidth_0();
        $!jf_lastHeight = $!jf_displayInfoSingleton.getLastHeight_0();
        $!jf_lastHalfWidth = $!jf_displayInfoSingleton.getLastHalfWidth_0();
        $!jf_lastHalfHeight = $!jf_displayInfoSingleton.getLastHalfHeight_0();
        self;
    }

    method jinit_GameTickDisplayInfoSingleton_0() {
        self.jinit_Object_0();
        self.initFields_GameTickDisplayInfoSingleton();
        self;
    }
    method getInstance_0() {
        $jci_GameTickDisplayInfoSingleton or org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton.jclinit;
        return $jsf_GameTickDisplayInfoSingleton__instance;
    }
    method update_0() {
        $!jf_lastWidth = $!jf_displayInfoSingleton.getLastWidth_0();
        $!jf_lastHeight = $!jf_displayInfoSingleton.getLastHeight_0();
        $!jf_lastHalfWidth = $!jf_displayInfoSingleton.getLastHalfWidth_0();
        $!jf_lastHalfHeight = $!jf_displayInfoSingleton.getLastHalfHeight_0();
    }
    method getLastWidth_0() {
        return $!jf_lastWidth;
    }
    method getLastHeight_0() {
        return $!jf_lastHeight;
    }
    method getLastHalfWidth_0() {
        return $!jf_lastHalfWidth;
    }
    method getLastHalfHeight_0() {
        return $!jf_lastHalfHeight;
    }
}


JR.register('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton', org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton);

