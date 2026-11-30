# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbeFactory;
my $jsf_AbeFactory__instance = Any;

class org::allbinary::logic::system::loader::AbeFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_useCustomLoader is rw = False;

    submethod TWEAK() { $jci_AbeFactory or org::allbinary::logic::system::loader::AbeFactory.jclinit; }

    method jclinit() {
        return if $jci_AbeFactory;
        $jci_AbeFactory = True;
        $jsf_AbeFactory__instance = JR.c('org::allbinary::logic::system::loader::AbeFactory').new.jinit_AbeFactory_0();
    }
    method jsget_instance() is rw { $jci_AbeFactory or org::allbinary::logic::system::loader::AbeFactory.jclinit; $jsf_AbeFactory__instance }

    method initFields_AbeFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_useCustomLoader = False;
        self;
    }
    method getInstance_0() {
        $jci_AbeFactory or org::allbinary::logic::system::loader::AbeFactory.jclinit;
        return $jsf_AbeFactory__instance;
    }
    method jinit_AbeFactory_0() {
        self.jinit_Object_0();
        self.initFields_AbeFactory();
        self;
    }
    method getInstance_2($abeClientInformation is copy, $className is copy) {
        {
            return self.getClass_2($abeClientInformation, $className).newInstance_0();
            CATCH { default {
                my $jcaughtN69510 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69510, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69510;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $!jf_logUtil.put_4((JR.s('Failure for: ') ~ JR.s($className)), self, 'getInstance(classname)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN69510, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69510;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $!jf_logUtil.put_4((JR.s('Failure for: ') ~ JR.s($className)), self, 'getInstance(classname)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69510);
                }
            } }
        }
    }
    method getInstance_4($abeClientInformation is copy, $className is copy, $classes is copy, $params is copy) {
        my $constructor = Any;
        {
            my $parent = JR.c('org::allbinary::logic::system::loader::WebappClassLoaderInfo').getLoader_0();
            if ($!jf_useCustomLoader) {
                my $loader = JR.c('org::allbinary::logic::system::loader::AbeClassLoader').new.jinit_AbeClassLoader_2($parent, JR.c('org::allbinary::logic::system::security::AbKeys').getInstance_0().getKey_2($abeClientInformation, $className));
                my $myClass = $loader.loadClass_1($className);
                $constructor = $myClass.getConstructor_1($classes);
                return $constructor.newInstance_1($params);
            } else {
                my $myClass = $parent.loadClass_1($className);
                $constructor = $myClass.getConstructor_1($classes);
                return $constructor.newInstance_1($params);
            }
            CATCH { default {
                my $jcaughtN70011 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70011, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70011;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Failure for: ');
                $stringBuffer.append_1($className);
                $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
                $stringBuffer.append_1(JR.c('org::allbinary::logic::java::anyType::ConstructorUtil').view_2($constructor, JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE));
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self, 'getInstance(className,params)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70011, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70011;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Failure for: ');
                $stringBuffer.append_1($className);
                $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
                $stringBuffer.append_1(JR.c('org::allbinary::logic::java::anyType::ConstructorUtil').view_2($constructor, JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE));
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self, 'getInstance(className,params)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70011);
                }
            } }
        }
    }
    method getClass_2($abeClientInformation is copy, $className is copy) {
        {
            my $parent = JR.c('org::allbinary::logic::system::loader::WebappClassLoaderInfo').getLoader_0();
            if ($!jf_useCustomLoader) {
                my $loader = JR.c('org::allbinary::logic::system::loader::AbeClassLoader').new.jinit_AbeClassLoader_2($parent, JR.c('org::allbinary::logic::system::security::AbKeys').getInstance_0().getKey_2($abeClientInformation, $className));
                my $c = $loader.loadClass_1($className);
                return $c;
            } else {
                my $c = $parent.loadClass_1($className);
                return $c;
            }
            CATCH { default {
                my $jcaughtN71338 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71338, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71338;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $!jf_logUtil.put_4((JR.s('Failure for: ') ~ JR.s($className)), self, 'getClass(className)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71338, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71338;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LOADERERROR)) {
                $!jf_logUtil.put_4((JR.s('Failure for: ') ~ JR.s($className)), self, 'getClass(className)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71338);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::loader::AbeFactory', org::allbinary::logic::system::loader::AbeFactory);

