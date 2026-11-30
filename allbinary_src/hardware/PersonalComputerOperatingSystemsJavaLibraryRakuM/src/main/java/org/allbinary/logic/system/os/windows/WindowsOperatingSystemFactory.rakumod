# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.windows
use v6.d;
need JR;
need java::lang::Object;
my $jci_WindowsOperatingSystemFactory;
my $jsf_WindowsOperatingSystemFactory__instance = Any;

class org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_WindowsOperatingSystemFactory or org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory.jclinit; }

    method jclinit() {
        return if $jci_WindowsOperatingSystemFactory;
        $jci_WindowsOperatingSystemFactory = True;
        $jsf_WindowsOperatingSystemFactory__instance = JR.c('org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory').new.jinit_WindowsOperatingSystemFactory_0();
    }
    method jsget_instance() is rw { $jci_WindowsOperatingSystemFactory or org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory.jclinit; $jsf_WindowsOperatingSystemFactory__instance }

    method initFields_WindowsOperatingSystemFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_WindowsOperatingSystemFactory or org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory.jclinit;
        return $jsf_WindowsOperatingSystemFactory__instance;
    }
    method jinit_WindowsOperatingSystemFactory_0() {
        self.jinit_Object_0();
        self.initFields_WindowsOperatingSystemFactory();
        self;
    }
    method getOperatingSystemInstance_0() {
        {
            my $operatingSystems = JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0();
            my $osName = JR.c('org::allbinary::logic::system::os::SystemProperties').getInstance_0().getName_0();
            my $operatingSystemInterface = Any;
            if (($osName.compareTo_1($operatingSystems.jf_WINDOWS_NT) == 0)) {
                $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::windows::WindowsOS').new.jinit_WindowsOS_0();
            } elsif (($osName.compareTo_1($operatingSystems.jf_WINDOWS_10) == 0)) {
                $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::windows::WindowsOS').new.jinit_WindowsOS_0();
            } elsif (($osName.compareTo_1($operatingSystems.jf_WINDOWS_11) == 0)) {
                $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::windows::WindowsOS').new.jinit_WindowsOS_0();
            } elsif (($osName.compareTo_1($operatingSystems.jf_WINDOWS2000) == 0)) {
                $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::windows::WindowsOS').new.jinit_WindowsOS_0();
            } elsif (($osName.compareTo_1($operatingSystems.jf_WINDOWS_XP) == 0)) {
                $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::windows::WindowsOS').new.jinit_WindowsOS_0();
            } elsif (($osName.compareTo_1($operatingSystems.jf_WINDOWS_VISTA) == 0)) {
                $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::windows::WindowsOS').new.jinit_WindowsOS_0();
            } else {
                if ($operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::windows::WindowsOS').new.jinit_WindowsOS_0();
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Specific Windows OS Not Supported: ') ~ JR.s($osName))));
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


JR.register('org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory', org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory);

