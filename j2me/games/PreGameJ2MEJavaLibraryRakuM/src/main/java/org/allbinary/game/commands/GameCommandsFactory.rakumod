# Generated Code Do Not Modify
# package org.allbinary.game.commands
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameCommandsFactory;
my $jsf_GameCommandsFactory__instance = Any;

class org::allbinary::game::commands::GameCommandsFactory is java::lang::Object {
    has $.jf_TOGGLE_FULLSCREEN is rw = Any;
    has $.jf_TOGGLE_KEYBOARD is rw = Any;
    has $.jf_SET_MENU_DISPLAYABLE is rw = Any;
    has $.jf_APPLICATION_UPDATE is rw = Any;
    has $.jf_DISPLAY_ABOUT is rw = Any;
    has $.jf_OPEN_WEB_URL is rw = Any;
    has $.jf_CLOSE_OPTIONS is rw = Any;
    has $.jf_DISPLAY_OPTIONS is rw = Any;
    has $.jf_START_TRACE is rw = Any;
    has $.jf_STOP_TRACE is rw = Any;
    has $.jf_DEFAULT_OPTIONS is rw = Any;
    has $.jf_SHOW_GAME_CANVAS is rw = Any;
    has $.jf_CLOSE_AND_SHOW_GAME_CANVAS is rw = Any;
    has $.jf_QUIT_COMMAND is rw = Any;
    has $.jf_RESTART_COMMAND is rw = Any;
    has $.jf_DISPLAY_SAVE_FORM is rw = Any;
    has $.jf_SAVE is rw = Any;
    has $.jf_DISPLAY_LOAD_FORM is rw = Any;
    has $.jf_LOAD_FILE is rw = Any;
    has $.jf_DELETE_FILE is rw = Any;
    has $.jf_EXIT_COMMAND is rw = Any;
    has $.jf_EXIT_WITHOUT_PROGRESS_COMMAND is rw = Any;
    has $.jf_START_COMMAND is rw = Any;
    has $.jf_CONTINUE_COMMAND is rw = Any;
    has $.jf_SELECT_COMMAND is rw = Any;
    has $.jf_FEATURE_UPDATE is rw = Any;
    has $.jf_BUY_COMMAND is rw = Any;

    submethod TWEAK() { $jci_GameCommandsFactory or org::allbinary::game::commands::GameCommandsFactory.jclinit; }

    method jclinit() {
        return if $jci_GameCommandsFactory;
        $jci_GameCommandsFactory = True;
        $jsf_GameCommandsFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GameCommandsFactory or org::allbinary::game::commands::GameCommandsFactory.jclinit; $jsf_GameCommandsFactory__instance }

    method initFields_GameCommandsFactory() {
        $!jf_TOGGLE_FULLSCREEN = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Toggle FullScreen', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_TOGGLE_KEYBOARD = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Keyboard', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_SET_MENU_DISPLAYABLE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Set Menu Displayable', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_APPLICATION_UPDATE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_UPDATE, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_DISPLAY_ABOUT = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4(JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_ABOUT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 2);
        $!jf_OPEN_WEB_URL = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Open Web URL', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 2);
        $!jf_CLOSE_OPTIONS = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Back', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_DISPLAY_OPTIONS = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4(JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_OPTIONS, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 2);
        $!jf_START_TRACE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Start Trace', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_STOP_TRACE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Stop Trace', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_DEFAULT_OPTIONS = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Default', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_SHOW_GAME_CANVAS = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Back to Game', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_CLOSE_AND_SHOW_GAME_CANVAS = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Back', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_QUIT_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Quit', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_STOP, 1);
        $!jf_RESTART_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Restart', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 0);
        $!jf_DISPLAY_SAVE_FORM = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Save To', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 3);
        $!jf_SAVE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Save', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 3);
        $!jf_DISPLAY_LOAD_FORM = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Load', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 3);
        $!jf_LOAD_FILE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Load File', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 3);
        $!jf_DELETE_FILE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Delete File', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_EXIT_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Exit', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_EXIT, 2);
        $!jf_EXIT_WITHOUT_PROGRESS_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Exit Without Progress', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_EXIT, 2);
        $!jf_START_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_START, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_CONTINUE_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Continue', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_SELECT_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Select', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_FEATURE_UPDATE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Feature Update', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_BUY_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('BUY', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        self;
    }
    method getInstance_0() {
        $jci_GameCommandsFactory or org::allbinary::game::commands::GameCommandsFactory.jclinit;
        if ((JR.same($jsf_GameCommandsFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameCommandsFactory__instance = JR.c('org::allbinary::game::commands::GameCommandsFactory').new.jinit_GameCommandsFactory_0();
        }
        return $jsf_GameCommandsFactory__instance;
    }
    method jinit_GameCommandsFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameCommandsFactory();
        self;
    }
}


JR.register('org::allbinary::game::commands::GameCommandsFactory', org::allbinary::game::commands::GameCommandsFactory);

