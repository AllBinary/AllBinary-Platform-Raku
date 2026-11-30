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

