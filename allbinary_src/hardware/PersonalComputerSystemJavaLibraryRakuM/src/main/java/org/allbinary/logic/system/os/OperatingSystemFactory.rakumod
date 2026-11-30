# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
my $jci_OperatingSystemFactory;
my $jsf_OperatingSystemFactory__instance = Any;

class org::allbinary::logic::system::os::OperatingSystemFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_genericOperatingSystem is rw = Any;
    has $.jf_hasDetected is rw = False;

    submethod TWEAK() { $jci_OperatingSystemFactory or org::allbinary::logic::system::os::OperatingSystemFactory.jclinit; }

    method jclinit() {
        return if $jci_OperatingSystemFactory;
        $jci_OperatingSystemFactory = True;
        $jsf_OperatingSystemFactory__instance = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').new.jinit_OperatingSystemFactory_0();
    }
    method jsget_instance() is rw { $jci_OperatingSystemFactory or org::allbinary::logic::system::os::OperatingSystemFactory.jclinit; $jsf_OperatingSystemFactory__instance }

    method initFields_OperatingSystemFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_genericOperatingSystem = JR.c('org::allbinary::logic::system::os::NoOperatingSystem').jsget_NO_OPERATING_SYSTEM;
        $!jf_hasDetected = False;
        self;
    }
    method getInstance_0() {
        $jci_OperatingSystemFactory or org::allbinary::logic::system::os::OperatingSystemFactory.jclinit;
        return $jsf_OperatingSystemFactory__instance;
    }
    method jinit_OperatingSystemFactory_0() {
        self.jinit_Object_0();
        self.initFields_OperatingSystemFactory();
        self;
    }
    method getOperatingSystemInstance_0() {
        {
            my $operatingSystems = JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0();
            my $systemProperties = JR.c('org::allbinary::logic::system::os::SystemProperties').getInstance_0();
            my $osName = $systemProperties.getName_0();
            my $osArch = $systemProperties.getArch_0();
            my $osVersion = $systemProperties.getVersion_0();
            if ((!$!jf_hasDetected)) {
                $!jf_logUtil.putF_3((JR.s('osName: ') ~ JR.s($osName)), self, $!jf_commonStrings.jf_GET_INSTANCE);
                $!jf_hasDetected = True;
                if (($osName.indexOf_1($operatingSystems.jf_LINUX) >= 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                        $!jf_logUtil.putF_3('Found a Linux OS', self, $!jf_commonStrings.jf_GET_INSTANCE);
                    }
                    $!jf_genericOperatingSystem = JR.c('org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
                } elsif (($osName.indexOf_1($operatingSystems.jf_WINDOWS) >= 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                        $!jf_logUtil.putF_3('Found a Windows OS', self, $!jf_commonStrings.jf_GET_INSTANCE);
                    }
                    $!jf_genericOperatingSystem = JR.c('org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
                } elsif (($osName.indexOf_1($operatingSystems.jf_SOLARIS) >= 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                        $!jf_logUtil.putF_3('Found a Solaris OS', self, $!jf_commonStrings.jf_GET_INSTANCE);
                    }
                    $!jf_genericOperatingSystem = JR.c('org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('OS Not Supported: ').append_1($osName).toString_0()));
                }
                my $log = JR.c('org::allbinary::logic::communication::log::LogFactory').getInstanceF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('OperatingSystem Info: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($!jf_genericOperatingSystem)).toString_0(), self, $!jf_commonStrings.jf_GET_INSTANCE);
                JR.c('java::lang::System').jsget_out.println_1($log.toString_0());
                $!jf_logUtil.putL_1($log);
            }
            return $!jf_genericOperatingSystem;
            CATCH { default {
                my $jcaughtN69962 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69962, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69962;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return JR.c('org::allbinary::logic::system::os::NoOperatingSystem').jsget_NO_OPERATING_SYSTEM;
                } else {
                    JR.throw($jcaughtN69962);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::os::OperatingSystemFactory', org::allbinary::logic::system::os::OperatingSystemFactory);

