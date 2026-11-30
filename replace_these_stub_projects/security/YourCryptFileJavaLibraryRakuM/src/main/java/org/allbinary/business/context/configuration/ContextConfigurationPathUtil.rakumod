# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_ContextConfigurationPathUtil;

class org::allbinary::business::context::configuration::ContextConfigurationPathUtil is java::lang::Object {

    submethod TWEAK() { $jci_ContextConfigurationPathUtil or org::allbinary::business::context::configuration::ContextConfigurationPathUtil.jclinit; }

    method jclinit() {
        return if $jci_ContextConfigurationPathUtil;
        $jci_ContextConfigurationPathUtil = True;
    }

    method initFields_ContextConfigurationPathUtil() {
        self;
    }

    method jinit_ContextConfigurationPathUtil_0() {
        self.jinit_Object_0();
        self.initFields_ContextConfigurationPathUtil();
        self;
    }
    method getAbFile_1($contextName is copy) {
        $jci_ContextConfigurationPathUtil or org::allbinary::business::context::configuration::ContextConfigurationPathUtil.jclinit;
        return Any;
    }
    method getAbPath_1($contextName is copy) {
        $jci_ContextConfigurationPathUtil or org::allbinary::business::context::configuration::ContextConfigurationPathUtil.jclinit;
        return Any;
    }
    method getPath_0() {
        $jci_ContextConfigurationPathUtil or org::allbinary::business::context::configuration::ContextConfigurationPathUtil.jclinit;
        return Any;
    }
    method getFileName_1($contextName is copy) {
        $jci_ContextConfigurationPathUtil or org::allbinary::business::context::configuration::ContextConfigurationPathUtil.jclinit;
        return Any;
    }
}


JR.register('org::allbinary::business::context::configuration::ContextConfigurationPathUtil', org::allbinary::business::context::configuration::ContextConfigurationPathUtil);

