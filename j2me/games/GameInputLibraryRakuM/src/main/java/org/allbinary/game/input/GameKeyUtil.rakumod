# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameKeyUtil;
my $jsf_GameKeyUtil__instance = Any;

class org::allbinary::game::input::GameKeyUtil is java::lang::Object {

    submethod TWEAK() { $jci_GameKeyUtil or org::allbinary::game::input::GameKeyUtil.jclinit; }

    method jclinit() {
        return if $jci_GameKeyUtil;
        $jci_GameKeyUtil = True;
        $jsf_GameKeyUtil__instance = JR.c('org::allbinary::game::input::GameKeyUtil').new.jinit_GameKeyUtil_0();
    }
    method jsget_instance() is rw { $jci_GameKeyUtil or org::allbinary::game::input::GameKeyUtil.jclinit; $jsf_GameKeyUtil__instance }

    method initFields_GameKeyUtil() {
        self;
    }

    method jinit_GameKeyUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameKeyUtil();
        self;
    }
    method isDirectionKey_1($key is copy) {
        if ((((($key == JR.c('javax::microedition::lcdui::Canvas').jsget_UP) || ($key == JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN)) || ($key == JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT)) || ($key == JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT))) {
            return True;
        } else {
            return False;
        }
    }
    method getInstance_0() {
        $jci_GameKeyUtil or org::allbinary::game::input::GameKeyUtil.jclinit;
        return $jsf_GameKeyUtil__instance;
    }
}


JR.register('org::allbinary::game::input::GameKeyUtil', org::allbinary::game::input::GameKeyUtil);

