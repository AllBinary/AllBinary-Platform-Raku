# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigsData;
my $jsf_LogConfigsData__instance = Any;

class org::allbinary::logic::communication::log::config::LogConfigsData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_LogConfigsData or org::allbinary::logic::communication::log::config::LogConfigsData.jclinit; }

    method jclinit() {
        return if $jci_LogConfigsData;
        $jci_LogConfigsData = True;
        $jsf_LogConfigsData__instance = JR.c('org::allbinary::logic::communication::log::config::LogConfigsData').new.jinit_LogConfigsData_0();
    }
    method jsget_instance() is rw { $jci_LogConfigsData or org::allbinary::logic::communication::log::config::LogConfigsData.jclinit; $jsf_LogConfigsData__instance }

    method initFields_LogConfigsData() {
        $!jf_NAME = 'LOG_CONFIGS_NAME';
        self;
    }

    method jinit_LogConfigsData_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigsData();
        self;
    }
    method getInstance_0() {
        $jci_LogConfigsData or org::allbinary::logic::communication::log::config::LogConfigsData.jclinit;
        return $jsf_LogConfigsData__instance;
    }
}


JR.register('org::allbinary::logic::communication::log::config::LogConfigsData', org::allbinary::logic::communication::log::config::LogConfigsData);

