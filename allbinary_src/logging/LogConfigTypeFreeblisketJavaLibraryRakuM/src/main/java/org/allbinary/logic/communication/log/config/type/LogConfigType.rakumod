# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigType;
my $jsf_LogConfigType__availableLogConfigTypes = Any;

class org::allbinary::logic::communication::log::config::type::LogConfigType is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_description is rw = Any;

    submethod TWEAK() { $jci_LogConfigType or org::allbinary::logic::communication::log::config::type::LogConfigType.jclinit; }

    method jclinit() {
        return if $jci_LogConfigType;
        $jci_LogConfigType = True;
        $jsf_LogConfigType__availableLogConfigTypes = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method jsget_availableLogConfigTypes() is rw { $jci_LogConfigType or org::allbinary::logic::communication::log::config::type::LogConfigType.jclinit; $jsf_LogConfigType__availableLogConfigTypes }

    method initFields_LogConfigType() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_LogConfigType_2($name is copy, $description is copy) {
        self.jinit_Object_0();
        self.initFields_LogConfigType();
        $!jf_name = $name;
        $!jf_description = $description;
        $jsf_LogConfigType__availableLogConfigTypes.add_1(self);
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getDescription_0() {
        return $!jf_description;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
    }
    method setDescription_1($value is copy) {
        $!jf_description = $value;
    }
}


JR.register('org::allbinary::logic::communication::log::config::type::LogConfigType', org::allbinary::logic::communication::log::config::type::LogConfigType);

