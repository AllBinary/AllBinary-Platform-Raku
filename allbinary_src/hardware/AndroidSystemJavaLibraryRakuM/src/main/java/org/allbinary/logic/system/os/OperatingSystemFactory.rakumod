# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
my $jci_OperatingSystemFactory;
my $jsf_OperatingSystemFactory__instance = Any;

class org::allbinary::logic::system::os::OperatingSystemFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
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
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $systemProperties = JR.c('org::allbinary::logic::system::os::SystemProperties').getInstance_0();
            my $osName = $systemProperties.getName_0();
            if ((!$!jf_hasDetected)) {
                $!jf_hasDetected = True;
                if (($osName.indexOf_1(JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0().jf_ANDROID) >= 0)) {
                    $!jf_logUtil.putF_3('Found a Android OS', self, $commonStrings.jf_GET_INSTANCE);
                    $!jf_genericOperatingSystem = JR.c('org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
                    $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Operating System Info: ').append_1($!jf_genericOperatingSystem.toString_0()).toString_0(), self, $commonStrings.jf_GET_INSTANCE);
                } elsif (($osName.indexOf_1(JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0().jf_HARMONY) >= 0)) {
                    $!jf_logUtil.putF_3('Found a Harmony OS', self, $commonStrings.jf_GET_INSTANCE);
                    $!jf_genericOperatingSystem = JR.c('org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
                    $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Operating System Info: ').append_1($!jf_genericOperatingSystem.toString_0()).toString_0(), self, $commonStrings.jf_GET_INSTANCE);
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('OS Not Supported: ').append_1($osName).toString_0()));
                }
            }
            CATCH { default {
                my $jcaughtN68404 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68404, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68404;
            $!jf_genericOperatingSystem = JR.c('org::allbinary::logic::system::os::NoOperatingSystem').jsget_NO_OPERATING_SYSTEM;
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
                } else {
                    JR.throw($jcaughtN68404);
                }
            } }
        }
        return $!jf_genericOperatingSystem;
    }
}


JR.register('org::allbinary::logic::system::os::OperatingSystemFactory', org::allbinary::logic::system::os::OperatingSystemFactory);

