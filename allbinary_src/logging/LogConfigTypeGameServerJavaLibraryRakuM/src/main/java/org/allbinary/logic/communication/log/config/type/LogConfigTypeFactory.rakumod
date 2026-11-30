# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigTypeFactory;
my $jsf_LogConfigTypeFactory__instance = Any;

class org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory is java::lang::Object {
    has $.jf_NO_DESCRIPTION is rw = Any;
    has $.jf_INIT_SERVER is rw = Any;
    has $.jf_LOBBY_SERVER is rw = Any;
    has $.jf_GAME_SERVER is rw = Any;
    has $.jf_GAME_SIMULATOR is rw = Any;
    has $.jf_CUSTOM_TYPES is rw = Any;

    submethod TWEAK() { $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_LogConfigTypeFactory;
        $jci_LogConfigTypeFactory = True;
        $jsf_LogConfigTypeFactory__instance = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').new.jinit_LogConfigTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit; $jsf_LogConfigTypeFactory__instance }

    method initFields_LogConfigTypeFactory() {
        $!jf_NO_DESCRIPTION = 'No Description';
        $!jf_INIT_SERVER = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Init Server', $!jf_NO_DESCRIPTION);
        $!jf_LOBBY_SERVER = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Lobby Server', $!jf_NO_DESCRIPTION);
        $!jf_GAME_SERVER = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Game Server', $!jf_NO_DESCRIPTION);
        $!jf_GAME_SIMULATOR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Game Simulator', $!jf_NO_DESCRIPTION);
        $!jf_CUSTOM_TYPES = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Custom Types', $!jf_NO_DESCRIPTION);
        self;
    }
    method getInstance_0() {
        $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit;
        return $jsf_LogConfigTypeFactory__instance;
    }
    method jinit_LogConfigTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigTypeFactory();
        JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.add_1($!jf_INIT_SERVER);
        self;
    }
}


JR.register('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory', org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory);

