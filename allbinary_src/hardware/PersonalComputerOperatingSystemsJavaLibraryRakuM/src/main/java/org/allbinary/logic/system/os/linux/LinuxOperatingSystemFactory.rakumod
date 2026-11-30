# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.linux
use v6.d;
need JR;
need java::lang::Object;
my $jci_LinuxOperatingSystemFactory;
my $jsf_LinuxOperatingSystemFactory__instance = Any;

class org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_LinuxOperatingSystemFactory or org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory.jclinit; }

    method jclinit() {
        return if $jci_LinuxOperatingSystemFactory;
        $jci_LinuxOperatingSystemFactory = True;
        $jsf_LinuxOperatingSystemFactory__instance = JR.c('org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory').new.jinit_LinuxOperatingSystemFactory_0();
    }
    method jsget_instance() is rw { $jci_LinuxOperatingSystemFactory or org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory.jclinit; $jsf_LinuxOperatingSystemFactory__instance }

    method initFields_LinuxOperatingSystemFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_LinuxOperatingSystemFactory or org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory.jclinit;
        return $jsf_LinuxOperatingSystemFactory__instance;
    }
    method jinit_LinuxOperatingSystemFactory_0() {
        self.jinit_Object_0();
        self.initFields_LinuxOperatingSystemFactory();
        self;
    }
    method getOperatingSystemInstance_0() {
        {
            my $operatingSystems = JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0();
            my $osName = JR.c('org::allbinary::logic::system::os::SystemProperties').getInstance_0().getName_0();
            my $operatingSystemInterface = Any;
            if (($osName.compareTo_1($operatingSystems.jf_LINUX) == 0)) {
                $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::linux::LinuxOS').new.jinit_LinuxOS_0();
            } else {
                if ($operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::linux::LinuxOS').new.jinit_LinuxOS_0();
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Specific Linux OS Not Supported: ') ~ JR.s($osName))));
                }
            }
            return $operatingSystemInterface;
            CATCH { default {
                my $jcaughtN69063 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69063, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69063;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return JR.c('org::allbinary::logic::system::os::NoOperatingSystem').jsget_NO_OPERATING_SYSTEM;
                } else {
                    JR.throw($jcaughtN69063);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory', org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory);

