# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigTypesData;
my $jsf_LogConfigTypesData__instance = Any;

class org::allbinary::logic::communication::log::config::type::LogConfigTypesData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;

    submethod TWEAK() { $jci_LogConfigTypesData or org::allbinary::logic::communication::log::config::type::LogConfigTypesData.jclinit; }

    method jclinit() {
        return if $jci_LogConfigTypesData;
        $jci_LogConfigTypesData = True;
        $jsf_LogConfigTypesData__instance = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypesData').new.jinit_LogConfigTypesData_0();
    }
    method jsget_instance() is rw { $jci_LogConfigTypesData or org::allbinary::logic::communication::log::config::type::LogConfigTypesData.jclinit; $jsf_LogConfigTypesData__instance }

    method initFields_LogConfigTypesData() {
        $!jf_NAME = 'LOG_CONFIG_TYPES_NAME';
        $!jf_DESCRIPTION = 'LOG_CONFIG_TYPES_DESCRIPTION';
        self;
    }

    method jinit_LogConfigTypesData_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigTypesData();
        self;
    }
    method getInstance_0() {
        $jci_LogConfigTypesData or org::allbinary::logic::communication::log::config::type::LogConfigTypesData.jclinit;
        return $jsf_LogConfigTypesData__instance;
    }
}


JR.register('org::allbinary::logic::communication::log::config::type::LogConfigTypesData', org::allbinary::logic::communication::log::config::type::LogConfigTypesData);

