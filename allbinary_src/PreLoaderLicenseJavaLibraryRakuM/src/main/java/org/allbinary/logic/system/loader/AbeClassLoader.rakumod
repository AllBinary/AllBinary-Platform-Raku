# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
need java::lang::ClassLoader;
my $jci_AbeClassLoader;
my $jsf_AbeClassLoader__classes = Any;
my $jsf_AbeClassLoader__PATH = Any;

class org::allbinary::logic::system::loader::AbeClassLoader is java::lang::ClassLoader {
    has $.jf_logUtil is rw = Any;
    has $.jf_abCryptUtil is rw = Any;
    has $.jf_LOAD_CLASS is rw = Any;
    has $.jf_ENCRYPTED_EXTENSION is rw = Any;
    has $.jf_key is rw = Any;

    submethod TWEAK() { $jci_AbeClassLoader or org::allbinary::logic::system::loader::AbeClassLoader.jclinit; }

    method jclinit() {
        return if $jci_AbeClassLoader;
        $jci_AbeClassLoader = True;
        java::lang::ClassLoader.jclinit;
        $jsf_AbeClassLoader__classes = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
    }
    method jsget_classes() is rw { $jci_AbeClassLoader or org::allbinary::logic::system::loader::AbeClassLoader.jclinit; $jsf_AbeClassLoader__classes }
    method jsget_PATH() is rw { $jci_AbeClassLoader or org::allbinary::logic::system::loader::AbeClassLoader.jclinit; $jsf_AbeClassLoader__PATH }

    method initFields_AbeClassLoader() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abCryptUtil = JR.c('org::allbinary::logic::system::security::AbCryptUtil').getInstance_0();
        $!jf_LOAD_CLASS = 'loadClass';
        $!jf_ENCRYPTED_EXTENSION = (JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP) ~ JR.s('abc'));
        self;
    }
    method jinit_AbeClassLoader_2($parent is copy, $key is copy) {
        self.jinit_ClassLoader_1($parent);
        self.initFields_AbeClassLoader();
        $!jf_key = $key;
        $jsf_AbeClassLoader__PATH = (JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s('WEB-INF/classes/'));
        self;
    }
    method findLoadedClass1_1($name is copy) {
        return $jsf_AbeClassLoader__classes.get_1($name);
    }
    method loadClass_1($name is copy) {
        return self.loadClass_2($name, False);
    }
    method loadClass_2($name is copy, $resolve is copy) {
        my $loadedWith = 'findLoadedClass1';
        my $logBuffer = JR.c('org::allbinary::logic::communication::log::LogBuffer').new.jinit_LogBuffer_0();
        {
            my $myClass = self.findLoadedClass1_1($name);
            if ((!($myClass).defined)) {
                {
                    $loadedWith = 'super.loadClass';
                    my $normalClass = self.java::lang::ClassLoader::loadClass_2($name, $resolve);
                    if ((($normalClass).defined)) {
                        return $normalClass;
                    }
                    CATCH { default {
                        my $jcaughtN71322 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN71322, JR.c('java::lang::ClassNotFoundException'))) {
                            my $e = $jcaughtN71322;
                    $logBuffer.add_1(JR.c('org::allbinary::logic::communication::log::LogFactory').getInstance_4((JR.s((JR.s((JR.s('Failed to Load Class: ') ~ JR.s($name))) ~ JR.s("\nwith: "))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS, $e));
                        } elsif (JR.instanceOf($jcaughtN71322, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN71322;
                    $logBuffer.add_1(JR.c('org::allbinary::logic::communication::log::LogFactory').getInstance_4((JR.s((JR.s((JR.s('Failed to Load Class: ') ~ JR.s($name))) ~ JR.s("\nwith: "))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS, $e));
                        } elsif (JR.instanceOf($jcaughtN71322, JR.c('java::lang::NoClassDefFoundError'))) {
                            my $e = $jcaughtN71322;
                    $logBuffer.add_1(JR.c('org::allbinary::logic::communication::log::LogFactory').getInstanceF_3((JR.s((JR.s((JR.s('NoClassDefFoundError Failed Loaded Class: ') ~ JR.s($name))) ~ JR.s("\nwith: "))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS));
                        } else {
                            JR.throw($jcaughtN71322);
                        }
                    } }
                }
                my $classBytes = self.loadClassBytesFromFile_1($name);
                if ((!($classBytes).defined)) {
                    JR.throw(JR.c('java::lang::ClassNotFoundException').new.jinit_ClassNotFoundException_1((JR.s((JR.s((JR.s('My Bytes not loaded for: ') ~ JR.s($name))) ~ JR.s("\nwith: "))) ~ JR.s('loadClassBytes'))));
                }
                $myClass = self.defineClass_4($name, $classBytes, 0, $classBytes.elems);
                if ((!($myClass).defined)) {
                    JR.throw(JR.c('java::lang::ClassNotFoundException').new.jinit_ClassNotFoundException_1((JR.s((JR.s((JR.s('My Class Not Defineable for: ') ~ JR.s($name))) ~ JR.s("\nwith: "))) ~ JR.s('loadClassBytes'))));
                }
                $jsf_AbeClassLoader__classes.put_2($name, $myClass);
            } else {
                $logBuffer.add_1(JR.c('org::allbinary::logic::communication::log::LogFactory').getInstanceF_3((JR.s((JR.s((JR.s('Already Loaded: ') ~ JR.s($name))) ~ JR.s("\nwith: "))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS));
            }
            self.resolveClass_1($myClass);
            return $myClass;
            CATCH { default {
                my $jcaughtN71135 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71135, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71135;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $logBuffer.logAll_0();
                $!jf_logUtil.put_4((JR.s((JR.s((JR.s('Failure loading: ') ~ JR.s($name))) ~ JR.s("\nwith: "))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71135);
                }
            } }
        }
    }
    method loadClassBytesFromFile_1($name is copy) {
        my $in = Any;
        my $cname = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        {
            $cname = (JR.s((JR.s($jsf_AbeClassLoader__PATH) ~ JR.s($name.replace_2(46, JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATORCHAR)))) ~ JR.s($!jf_ENCRYPTED_EXTENSION));
            $in = JR.c('java::io::FileInputStream').new.jinit_FileInputStream_1($cname);
            my $decrypted = $!jf_abCryptUtil.decrypt_2($in, $!jf_key);
            return $decrypted;
            CATCH { default {
                my $jcaughtN72588 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72588, JR.c('java::io::IOException'))) {
                    my $e = $jcaughtN72588;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $!jf_logUtil.put_4((JR.s((JR.s((JR.s('(Before LogBuffer Output) Failure loading Encrypted: ') ~ JR.s($name))) ~ JR.s(' File: '))) ~ JR.s($cname)), 'AbeClassLoader', 'loadClassBytes', $e);
            }
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($in);
                } elsif (JR.instanceOf($jcaughtN72588, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72588;
            my $loadedWith = 'loadClassBytes';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $!jf_logUtil.put_4((JR.s((JR.s((JR.s((JR.s((JR.s('(Before LogBuffer Output) Failed to Loaded Class: ') ~ JR.s($name))) ~ JR.s(' File: '))) ~ JR.s($cname))) ~ JR.s("\nwith: "))) ~ JR.s($loadedWith)), self, 'loadClassBytes', $e);
            }
                } elsif (JR.instanceOf($jcaughtN72588, JR.c('java::lang::NoClassDefFoundError'))) {
                    my $e = $jcaughtN72588;
            my $loadedWith = 'loadClassBytes';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s('(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ') ~ JR.s($name))) ~ JR.s(' File: '))) ~ JR.s($cname))) ~ JR.s("\nwith: "))) ~ JR.s($loadedWith)), self, 'loadClassBytes');
            }
                } else {
                    JR.throw($jcaughtN72588);
                }
            } }
        }
        return Any;
    }
    method oldLoadClass_2($name is copy, $resolve is copy) {
        my $loadedWith = 'findLoadedClass1';
        {
            my $myClass = self.findLoadedClass1_1($name);
            if ((!($myClass).defined)) {
                {
                    $loadedWith = 'super.loadClass';
                    my $normalClass = self.java::lang::ClassLoader::loadClass_2($name, $resolve);
                    if ((($normalClass).defined)) {
                        return $normalClass;
                    }
                    CATCH { default {
                        my $jcaughtN73823 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN73823, JR.c('java::lang::ClassNotFoundException'))) {
                            my $e = $jcaughtN73823;
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADER)) {
                        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Failed Loaded Class: ') ~ JR.s($name))) ~ JR.s(' with: '))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS);
                    }
                        } elsif (JR.instanceOf($jcaughtN73823, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN73823;
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADER)) {
                        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Failed Loaded Class: ') ~ JR.s($name))) ~ JR.s(' with: '))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS);
                    }
                        } elsif (JR.instanceOf($jcaughtN73823, JR.c('java::lang::NoClassDefFoundError'))) {
                            my $e = $jcaughtN73823;
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADER)) {
                        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Failed Loaded Class: ') ~ JR.s($name))) ~ JR.s(' with: '))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS);
                    }
                        } else {
                            JR.throw($jcaughtN73823);
                        }
                    } }
                }
                $loadedWith = 'loadClassBytes';
                my $classBytes = self.loadClassBytesFromFile_1($name);
                if ((!($classBytes).defined)) {
                    JR.throw(JR.c('java::lang::ClassNotFoundException').new.jinit_ClassNotFoundException_1((JR.s('Bytes not loaded for: ') ~ JR.s($name))));
                }
                $myClass = self.defineClass_4($name, $classBytes, 0, $classBytes.elems);
                if ((!($myClass).defined)) {
                    JR.throw(JR.c('java::lang::ClassNotFoundException').new.jinit_ClassNotFoundException_1((JR.s('Class Not Defineable for: ') ~ JR.s($name))));
                }
                $jsf_AbeClassLoader__classes.put_2($name, $myClass);
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADER)) {
                    $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Already Loaded: ') ~ JR.s($name))) ~ JR.s(' with: '))) ~ JR.s($loadedWith)), self, $!jf_LOAD_CLASS);
                }
            }
            self.resolveClass_1($myClass);
            return $myClass;
            CATCH { default {
                my $jcaughtN73590 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73590, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73590;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $!jf_logUtil.put_4((JR.s('Failure loading: ') ~ JR.s($name)), 'AbeClassLoader', $!jf_LOAD_CLASS, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73590);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::loader::AbeClassLoader', org::allbinary::logic::system::loader::AbeClassLoader);

