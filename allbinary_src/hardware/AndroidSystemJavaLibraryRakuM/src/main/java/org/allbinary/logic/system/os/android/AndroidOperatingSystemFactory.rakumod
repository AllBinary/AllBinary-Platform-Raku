# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidOperatingSystemFactory;
my $jsf_AndroidOperatingSystemFactory__instance = Any;

class org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_tsUtil is rw = Any;

    submethod TWEAK() { $jci_AndroidOperatingSystemFactory or org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory.jclinit; }

    method jclinit() {
        return if $jci_AndroidOperatingSystemFactory;
        $jci_AndroidOperatingSystemFactory = True;
        $jsf_AndroidOperatingSystemFactory__instance = JR.c('org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory').new.jinit_AndroidOperatingSystemFactory_0();
    }
    method jsget_instance() is rw { $jci_AndroidOperatingSystemFactory or org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory.jclinit; $jsf_AndroidOperatingSystemFactory__instance }

    method initFields_AndroidOperatingSystemFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_AndroidOperatingSystemFactory or org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory.jclinit;
        return $jsf_AndroidOperatingSystemFactory__instance;
    }
    method jinit_AndroidOperatingSystemFactory_0() {
        self.jinit_Object_0();
        self.initFields_AndroidOperatingSystemFactory();
        self;
    }
    method getOperatingSystemInstance_0() {
        {
            my $GenericOperatingSystem = Any;
            my $systemProperties = JR.c('org::allbinary::logic::system::os::SystemProperties').getInstance_0();
            my $osName = $systemProperties.getName_0();
            if (($!jf_tsUtil.compareTo_2($osName, JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0().jf_ANDROID) == 0)) {
                $GenericOperatingSystem = JR.c('org::allbinary::logic::system::os::android::AndroidOS').new.jinit_AndroidOS_0();
            } else {
                if (JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0().isUnknownSpecificOSAllowed_0()) {
                    $GenericOperatingSystem = JR.c('org::allbinary::logic::system::os::android::AndroidOS').new.jinit_AndroidOS_0();
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Specific Android OS Not Supported: ') ~ JR.s($osName))));
                }
            }
            return $GenericOperatingSystem;
            CATCH { default {
                my $jcaughtN68447 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68447, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68447;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4('Failed to get OperatingSystem returning NoOperatingSystem', self, $commonStrings.jf_GET_INSTANCE, $e);
            return JR.c('org::allbinary::logic::system::os::NoOperatingSystem').jsget_NO_OPERATING_SYSTEM;
                } else {
                    JR.throw($jcaughtN68447);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory', org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory);

