# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.command
use v6.d;
need JR;
need java::lang::Object;
my $jci_MyCommandsFactory;
my $jsf_MyCommandsFactory__instance = Any;

class org::allbinary::graphics::displayable::command::MyCommandsFactory is java::lang::Object {
    has $.jf_NO_COMMAND is rw = Any;
    has $.jf_GAUGE_CHANGE is rw = Any;
    has $.jf_SET_DISPLAYABLE is rw = Any;
    has $.jf_PAUSE_COMMAND is rw = Any;
    has $.jf_RESUME_COMMAND is rw = Any;

    submethod TWEAK() { $jci_MyCommandsFactory or org::allbinary::graphics::displayable::command::MyCommandsFactory.jclinit; }

    method jclinit() {
        return if $jci_MyCommandsFactory;
        $jci_MyCommandsFactory = True;
        $jsf_MyCommandsFactory__instance = JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').new.jinit_MyCommandsFactory_0();
    }
    method jsget_instance() is rw { $jci_MyCommandsFactory or org::allbinary::graphics::displayable::command::MyCommandsFactory.jclinit; $jsf_MyCommandsFactory__instance }

    method initFields_MyCommandsFactory() {
        $!jf_NO_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.i32(-1), JR.i32(-1));
        $!jf_GAUGE_CHANGE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('GAUGE_CHANGE', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_ITEM, 1);
        $!jf_SET_DISPLAYABLE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Display', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 2);
        $!jf_PAUSE_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Pause', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 0);
        $!jf_RESUME_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Resume', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 0);
        self;
    }
    method getInstance_0() {
        $jci_MyCommandsFactory or org::allbinary::graphics::displayable::command::MyCommandsFactory.jclinit;
        return $jsf_MyCommandsFactory__instance;
    }
    method jinit_MyCommandsFactory_0() {
        self.jinit_Object_0();
        self.initFields_MyCommandsFactory();
        self;
    }
}


JR.register('org::allbinary::graphics::displayable::command::MyCommandsFactory', org::allbinary::graphics::displayable::command::MyCommandsFactory);

