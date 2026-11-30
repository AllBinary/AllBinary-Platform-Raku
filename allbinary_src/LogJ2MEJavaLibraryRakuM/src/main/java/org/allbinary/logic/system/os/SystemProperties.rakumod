# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
my $jci_SystemProperties;
my $jsf_SystemProperties__instance = Any;

class org::allbinary::logic::system::os::SystemProperties is java::lang::Object {
    has $.jf_OS_NAME is rw = Any;
    has $.jf_OS_ARCH is rw = Any;
    has $.jf_OS_VERSION is rw = Any;
    has $.jf_USER_HOME is rw = Any;

    submethod TWEAK() { $jci_SystemProperties or org::allbinary::logic::system::os::SystemProperties.jclinit; }

    method jclinit() {
        return if $jci_SystemProperties;
        $jci_SystemProperties = True;
        $jsf_SystemProperties__instance = JR.c('org::allbinary::logic::system::os::SystemProperties').new.jinit_SystemProperties_0();
    }
    method jsget_instance() is rw { $jci_SystemProperties or org::allbinary::logic::system::os::SystemProperties.jclinit; $jsf_SystemProperties__instance }

    method initFields_SystemProperties() {
        $!jf_OS_NAME = 'os.name';
        $!jf_OS_ARCH = 'os.arch';
        $!jf_OS_VERSION = 'os.version';
        $!jf_USER_HOME = 'user.home';
        self;
    }
    method getInstance_0() {
        $jci_SystemProperties or org::allbinary::logic::system::os::SystemProperties.jclinit;
        return $jsf_SystemProperties__instance;
    }
    method jinit_SystemProperties_0() {
        self.jinit_Object_0();
        self.initFields_SystemProperties();
        self;
    }
    method getName_0() {
        return JR.c('java::lang::System').getProperty_1($!jf_OS_NAME);
    }
    method getArch_0() {
        return JR.c('java::lang::System').getProperty_1($!jf_OS_ARCH);
    }
    method getVersion_0() {
        return JR.c('java::lang::System').getProperty_1($!jf_OS_VERSION);
    }
    method getUserHomePath_0() {
        return JR.c('java::lang::System').getProperty_1($!jf_USER_HOME);
    }
}


JR.register('org::allbinary::logic::system::os::SystemProperties', org::allbinary::logic::system::os::SystemProperties);

