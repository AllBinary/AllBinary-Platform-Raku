# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.env
use v6.d;
need JR;
need java::lang::Object;
my $jci_RuntimeEnvironmentVariables;

class org::allbinary::logic::system::os::env::RuntimeEnvironmentVariables is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_RuntimeEnvironmentVariables or org::allbinary::logic::system::os::env::RuntimeEnvironmentVariables.jclinit; }

    method jclinit() {
        return if $jci_RuntimeEnvironmentVariables;
        $jci_RuntimeEnvironmentVariables = True;
    }

    method initFields_RuntimeEnvironmentVariables() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_RuntimeEnvironmentVariables_0() {
        self.jinit_Object_0();
        self.initFields_RuntimeEnvironmentVariables();
        self;
    }
    method getTest1_0() {
        return JR.c('java::lang::System').getProperty_1('java.java.home');
    }
    method getVariable_1($var is copy) {
        my $environmentVariables = self.get_0();
        return $environmentVariables.getProperty_1($var);
    }
    method get_0() {
        {
            my $process = Any;
            my $environmentVariables = JR.c('java::util::Properties').new.jinit_Properties_0();
            my $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
            my $osName = $operatingSystemInterface.getName_0();
            my $linuxCommand = 'env';
            my $windowsCommand = 'cmd.exe /c set';
            my $solarisCommand = $linuxCommand;
            my $operatingSystems = JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0();
            if (($osName.compareTo_1($operatingSystems.jf_LINUX) == 0)) {
                $process = JR.c('java::lang::Runtime').getRuntime_0().exec_1($linuxCommand);
            } elsif (($osName.indexOf_1($operatingSystems.jf_WINDOWS) >= 0)) {
                $process = JR.c('java::lang::Runtime').getRuntime_0().exec_1($windowsCommand);
            } elsif (($osName.compareTo_1($operatingSystems.jf_SOLARIS) == 0)) {
                $process = JR.c('java::lang::Runtime').getRuntime_0().exec_1($solarisCommand);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_0());
            }
            my $processInputStreamReader = JR.c('java::io::InputStreamReader').new.jinit_InputStreamReader_1($process.getInputStream_0());
            my $bufferedReader = JR.c('java::io::BufferedReader').new.jinit_BufferedReader_1($processInputStreamReader);
            my $keyValuePair = Any;
            while ((((($keyValuePair = $bufferedReader.readLine_0()))).defined)) {
                my $index = $keyValuePair.indexOf_1(61);
                my $key = $keyValuePair.substring_2(0, $index);
                my $value = $keyValuePair.substring_1(JR.i32($index + 1));
                $environmentVariables.put_2($key, $value);
            }
            return $environmentVariables;
            CATCH { default {
                my $jcaughtN69617 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69617, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69617;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'get()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69617);
                }
            } }
        }
    }
    method getTempDir_0() {
        {
            return JR.c('java::lang::System').getProperty_1('java.io.tmpdir');
            CATCH { default {
                my $jcaughtN70876 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70876, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70876;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getTempDir()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70876);
                }
            } }
        }
    }
    method getLibraryPath_0() {
        {
            return JR.c('java::lang::System').getProperty_1('java.library.path');
            CATCH { default {
                my $jcaughtN71113 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71113, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71113;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getLibraryPath()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71113);
                }
            } }
        }
    }
    method getClassPath_0() {
        {
            return JR.c('java::lang::System').getProperty_1('java.class.path');
            CATCH { default {
                my $jcaughtN71350 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71350, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71350;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getClassPath()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71350);
                }
            } }
        }
    }
    method updateLibraryPath_1($libPath is copy) {
        {
            my $existingPath = self.getLibraryPath_0();
            JR.c('java::lang::System').setProperty_2('java.library.path', (JR.s((JR.s($libPath) ~ JR.s(':'))) ~ JR.s($existingPath)));
            CATCH { default {
                my $jcaughtN71587 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71587, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71587;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'updateLibraryPath()', $e);
            }
                } else {
                    JR.throw($jcaughtN71587);
                }
            } }
        }
    }
    method getUserHome_0() {
        {
            return JR.c('java::lang::System').getProperty_1('user.home');
            CATCH { default {
                my $jcaughtN71905 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71905, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71905;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getUserHome()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71905);
                }
            } }
        }
    }
    method getUserDir_0() {
        {
            return JR.c('java::lang::System').getProperty_1('user.dir');
            CATCH { default {
                my $jcaughtN72142 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72142, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72142;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getUserDir()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72142);
                }
            } }
        }
    }
    method set_0() {
        {
            CATCH { default {
                my $jcaughtN72379 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72379, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72379;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'get()', $e);
            }
                } else {
                    JR.throw($jcaughtN72379);
                }
            } }
        }
    }
    method setVariable_2($var is copy, $val is copy) {
        {
            my $process = Any;
            my $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
            my $operatingSystems = JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0();
            my $osName = $operatingSystemInterface.getName_0();
            my $windowsCommand = (JR.s((JR.s((JR.s('cmd.exe /c set') ~ JR.s($var))) ~ JR.s('='))) ~ JR.s($val));
            if (($osName.compareTo_1($operatingSystems.jf_LINUX) == 0)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_0());
            } elsif (($osName.indexOf_1($operatingSystems.jf_WINDOWS) >= 0)) {
                $process = JR.c('java::lang::Runtime').getRuntime_0().exec_1($windowsCommand);
            } elsif (($osName.compareTo_1($operatingSystems.jf_SOLARIS) == 0)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_0());
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_0());
            }
            CATCH { default {
                my $jcaughtN72574 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72574, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72574;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'setVariable()', $e);
            }
                } else {
                    JR.throw($jcaughtN72574);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::os::env::RuntimeEnvironmentVariables', org::allbinary::logic::system::os::env::RuntimeEnvironmentVariables);

