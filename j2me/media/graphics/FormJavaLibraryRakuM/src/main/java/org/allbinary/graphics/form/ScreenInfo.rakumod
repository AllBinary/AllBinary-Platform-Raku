# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenInfo;
my $jsf_ScreenInfo__instance = Any;

class org::allbinary::graphics::form::ScreenInfo is java::lang::Object {
    has $.jf_SMALL_WIDTH is rw = 0;
    has $.jf_SMALL_HEIGHT is rw = 0;
    has $.jf_MEDIUM_WIDTH is rw = 0;
    has $.jf_MEDIUM_HEIGHT is rw = 0;

    submethod TWEAK() { $jci_ScreenInfo or org::allbinary::graphics::form::ScreenInfo.jclinit; }

    method jclinit() {
        return if $jci_ScreenInfo;
        $jci_ScreenInfo = True;
        $jsf_ScreenInfo__instance = JR.c('org::allbinary::graphics::form::ScreenInfo').new.jinit_ScreenInfo_0();
    }
    method jsget_instance() is rw { $jci_ScreenInfo or org::allbinary::graphics::form::ScreenInfo.jclinit; $jsf_ScreenInfo__instance }

    method initFields_ScreenInfo() {
        $!jf_SMALL_WIDTH = 320;
        $!jf_SMALL_HEIGHT = 240;
        $!jf_MEDIUM_WIDTH = 800;
        $!jf_MEDIUM_HEIGHT = 600;
        self;
    }

    method jinit_ScreenInfo_0() {
        self.jinit_Object_0();
        self.initFields_ScreenInfo();
        self;
    }
    method getInstance_0() {
        $jci_ScreenInfo or org::allbinary::graphics::form::ScreenInfo.jclinit;
        return $jsf_ScreenInfo__instance;
    }
}


JR.register('org::allbinary::graphics::form::ScreenInfo', org::allbinary::graphics::form::ScreenInfo);

