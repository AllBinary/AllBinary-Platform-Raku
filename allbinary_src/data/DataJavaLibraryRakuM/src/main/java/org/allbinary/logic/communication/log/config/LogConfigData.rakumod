# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigData;
my $jsf_LogConfigData__instance = Any;

class org::allbinary::logic::communication::log::config::LogConfigData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;
    has $.jf_FILE is rw = Any;

    submethod TWEAK() { $jci_LogConfigData or org::allbinary::logic::communication::log::config::LogConfigData.jclinit; }

    method jclinit() {
        return if $jci_LogConfigData;
        $jci_LogConfigData = True;
        $jsf_LogConfigData__instance = JR.c('org::allbinary::logic::communication::log::config::LogConfigData').new.jinit_LogConfigData_0();
    }
    method jsget_instance() is rw { $jci_LogConfigData or org::allbinary::logic::communication::log::config::LogConfigData.jclinit; $jsf_LogConfigData__instance }

    method initFields_LogConfigData() {
        $!jf_NAME = 'LOG_CONFIG_NAME';
        $!jf_DESCRIPTION = 'LOG_CONFIG_DESCRIPTION';
        $!jf_FILE = 'LOG_CONFIG_FILE';
        self;
    }
    method getInstance_0() {
        $jci_LogConfigData or org::allbinary::logic::communication::log::config::LogConfigData.jclinit;
        return $jsf_LogConfigData__instance;
    }
    method jinit_LogConfigData_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::log::config::LogConfigData', org::allbinary::logic::communication::log::config::LogConfigData);

