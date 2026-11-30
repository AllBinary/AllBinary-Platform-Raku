# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigTypeData;
my $jsf_LogConfigTypeData__instance = Any;

class org::allbinary::logic::communication::log::config::type::LogConfigTypeData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;

    submethod TWEAK() { $jci_LogConfigTypeData or org::allbinary::logic::communication::log::config::type::LogConfigTypeData.jclinit; }

    method jclinit() {
        return if $jci_LogConfigTypeData;
        $jci_LogConfigTypeData = True;
        $jsf_LogConfigTypeData__instance = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeData').new.jinit_LogConfigTypeData_0();
    }
    method jsget_instance() is rw { $jci_LogConfigTypeData or org::allbinary::logic::communication::log::config::type::LogConfigTypeData.jclinit; $jsf_LogConfigTypeData__instance }

    method initFields_LogConfigTypeData() {
        $!jf_NAME = 'LOG_CONFIG_TYPE_NAME';
        $!jf_DESCRIPTION = 'LOG_CONFIG_TYPE_DESCRIPTION';
        self;
    }
    method getInstance_0() {
        $jci_LogConfigTypeData or org::allbinary::logic::communication::log::config::type::LogConfigTypeData.jclinit;
        return $jsf_LogConfigTypeData__instance;
    }
    method jinit_LogConfigTypeData_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigTypeData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::log::config::type::LogConfigTypeData', org::allbinary::logic::communication::log::config::type::LogConfigTypeData);

