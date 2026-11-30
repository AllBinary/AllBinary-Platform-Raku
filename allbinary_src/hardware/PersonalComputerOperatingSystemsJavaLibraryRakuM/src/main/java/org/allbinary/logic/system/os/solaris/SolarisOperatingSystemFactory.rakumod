# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.solaris
use v6.d;
need JR;
need java::lang::Object;
my $jci_SolarisOperatingSystemFactory;
my $jsf_SolarisOperatingSystemFactory__instance = Any;

class org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_SolarisOperatingSystemFactory or org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory.jclinit; }

    method jclinit() {
        return if $jci_SolarisOperatingSystemFactory;
        $jci_SolarisOperatingSystemFactory = True;
        $jsf_SolarisOperatingSystemFactory__instance = JR.c('org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory').new.jinit_SolarisOperatingSystemFactory_0();
    }
    method jsget_instance() is rw { $jci_SolarisOperatingSystemFactory or org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory.jclinit; $jsf_SolarisOperatingSystemFactory__instance }

    method initFields_SolarisOperatingSystemFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_SolarisOperatingSystemFactory or org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory.jclinit;
        return $jsf_SolarisOperatingSystemFactory__instance;
    }
    method jinit_SolarisOperatingSystemFactory_0() {
        self.jinit_Object_0();
        self.initFields_SolarisOperatingSystemFactory();
        self;
    }
    method getOperatingSystemInstance_0() {
        {
            my $operatingSystems = JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0();
            my $osName = JR.c('org::allbinary::logic::system::os::SystemProperties').getInstance_0().getName_0();
            my $operatingSystemInterface = Any;
            if (($osName.compareTo_1($operatingSystems.jf_SOLARIS) == 0)) {
                $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::solaris::SolarisOS').new.jinit_SolarisOS_0();
            } else {
                if ($operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::solaris::SolarisOS').new.jinit_SolarisOS_0();
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Specific Solaris OS Not Supported: ') ~ JR.s($osName))));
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


JR.register('org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory', org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory);

