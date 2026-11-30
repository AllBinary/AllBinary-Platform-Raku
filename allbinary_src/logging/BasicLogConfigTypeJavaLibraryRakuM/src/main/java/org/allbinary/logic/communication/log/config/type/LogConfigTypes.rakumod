# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigTypes;
my $jsf_LogConfigTypes__LOGGING = Any;

class org::allbinary::logic::communication::log::config::type::LogConfigTypes is java::lang::Object {

    submethod TWEAK() { $jci_LogConfigTypes or org::allbinary::logic::communication::log::config::type::LogConfigTypes.jclinit; }

    method jclinit() {
        return if $jci_LogConfigTypes;
        $jci_LogConfigTypes = True;
        $jsf_LogConfigTypes__LOGGING = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method jsget_LOGGING() is rw { $jci_LogConfigTypes or org::allbinary::logic::communication::log::config::type::LogConfigTypes.jclinit; $jsf_LogConfigTypes__LOGGING }

    method initFields_LogConfigTypes() {
        self;
    }
    method jinit_LogConfigTypes_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigTypes();
        self;
    }
}


JR.register('org::allbinary::logic::communication::log::config::type::LogConfigTypes', org::allbinary::logic::communication::log::config::type::LogConfigTypes);

