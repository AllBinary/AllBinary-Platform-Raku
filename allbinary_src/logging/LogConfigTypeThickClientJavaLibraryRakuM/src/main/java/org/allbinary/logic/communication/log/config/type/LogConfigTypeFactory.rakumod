# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigTypeFactory;
my $jsf_LogConfigTypeFactory__instance = Any;

class org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory is java::lang::Object {
    has $.jf_NO_DESCRIPTION is rw = Any;
    has $.jf_OS is rw = Any;
    has $.jf_FACTORYERROR is rw = Any;
    has $.jf_FILE is rw = Any;
    has $.jf_FILEERROR is rw = Any;
    has $.jf_IDLOGGING is rw = Any;
    has $.jf_REPLACE is rw = Any;
    has $.jf_REPLACE_INFO is rw = Any;
    has $.jf_REPLACEERROR is rw = Any;

    submethod TWEAK() { $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_LogConfigTypeFactory;
        $jci_LogConfigTypeFactory = True;
        $jsf_LogConfigTypeFactory__instance = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').new.jinit_LogConfigTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit; $jsf_LogConfigTypeFactory__instance }

    method initFields_LogConfigTypeFactory() {
        $!jf_NO_DESCRIPTION = 'No Description';
        $!jf_OS = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Operating System', $!jf_NO_DESCRIPTION);
        $!jf_FACTORYERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Factory Error', $!jf_NO_DESCRIPTION);
        $!jf_FILE = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('File', $!jf_NO_DESCRIPTION);
        $!jf_FILEERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('File Error', $!jf_NO_DESCRIPTION);
        $!jf_IDLOGGING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('ID Logging', $!jf_NO_DESCRIPTION);
        $!jf_REPLACE = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Replace', $!jf_NO_DESCRIPTION);
        $!jf_REPLACE_INFO = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Replace Info', $!jf_NO_DESCRIPTION);
        $!jf_REPLACEERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Replace Error', $!jf_NO_DESCRIPTION);
        self;
    }
    method getInstance_0() {
        $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit;
        return $jsf_LogConfigTypeFactory__instance;
    }
    method jinit_LogConfigTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigTypeFactory();
        JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.add_1($!jf_OS);
        JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.add_1($!jf_FACTORYERROR);
        self;
    }
}


JR.register('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory', org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory);

