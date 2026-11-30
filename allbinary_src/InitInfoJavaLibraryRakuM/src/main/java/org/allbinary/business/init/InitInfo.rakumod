# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitInfo;
my $jsf_InitInfo__instance = Any;

class org::allbinary::business::init::InitInfo is java::lang::Object {
    has $.jf_TESTING is rw = Any;
    has $.jf_MAINPATH is rw = Any;
    has $.jf_TESTHTMLPATH is rw = Any;
    has $.jf_testing is rw = Any;
    has $.jf_mainPath is rw = Any;
    has $.jf_testHtmlPath is rw = Any;
    has $.jf_hasRead is rw = False;

    submethod TWEAK() { $jci_InitInfo or org::allbinary::business::init::InitInfo.jclinit; }

    method jclinit() {
        return if $jci_InitInfo;
        $jci_InitInfo = True;
        $jsf_InitInfo__instance = JR.c('org::allbinary::business::init::InitInfo').new.jinit_InitInfo_0();
    }
    method jsget_instance() is rw { $jci_InitInfo or org::allbinary::business::init::InitInfo.jclinit; $jsf_InitInfo__instance }

    method initFields_InitInfo() {
        $!jf_TESTING = 'TESTING';
        $!jf_MAINPATH = 'MAINPATH';
        $!jf_TESTHTMLPATH = 'TESTHTMLPATH';
        $!jf_testing = Any;
        $!jf_mainPath = Any;
        $!jf_testHtmlPath = Any;
        $!jf_hasRead = False;
        self;
    }
    method getInstance_0() {
        $jci_InitInfo or org::allbinary::business::init::InitInfo.jclinit;
        return $jsf_InitInfo__instance;
    }
    method jinit_InitInfo_0() {
        self.jinit_Object_0();
        self.initFields_InitInfo();
        self;
    }
    method set_0() {
        {
            my $initInfoEntity = JR.c('org::allbinary::business::init::InitInfoEntity').new.jinit_InitInfoEntity_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('created entity', 'InitInfo', 'set()');
            }
            if ((!$initInfoEntity.is_0())) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('adding', 'InitInfo', 'set()');
                }
                $initInfoEntity.add_0();
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('update', 'InitInfo', 'set()');
                }
                $initInfoEntity.update_0();
            }
            $!jf_hasRead = False;
            CATCH { default {
                my $jcaughtN71840 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71840, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71840;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('error', 'InitInfo', 'set()', $e);
            }
                } else {
                    JR.throw($jcaughtN71840);
                }
            } }
        }
    }
    method set_1($hashMap is copy) {
        {
            $!jf_testing = $hashMap.get_1($!jf_TESTING);
            $!jf_mainPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($hashMap.get_1($!jf_MAINPATH), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            $!jf_testHtmlPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($hashMap.get_1($!jf_TESTHTMLPATH), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            CATCH { default {
                my $jcaughtN72464 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72464, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72464;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('error', 'InitInfo', 'set()', $e);
            }
                } else {
                    JR.throw($jcaughtN72464);
                }
            } }
        }
    }
    method get_0() {
        {
            $!jf_testing = Any;
            $!jf_mainPath = Any;
            $!jf_testHtmlPath = Any;
            my $initInfoEntity = JR.c('org::allbinary::business::init::InitInfoEntity').new.jinit_InitInfoEntity_0();
            $initInfoEntity.get_0();
            CATCH { default {
                my $jcaughtN72924 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72924, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72924;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('error', 'InitInfo', 'set()', $e);
            }
            return;
                } else {
                    JR.throw($jcaughtN72924);
                }
            } }
        }
    }
    method setHasRead_1($value is copy) {
        $!jf_hasRead = $value;
    }
    method updateIfNeeded_0() {
        {
            if ((!$!jf_hasRead)) {
                $!jf_hasRead = True;
                self.get_0();
            }
            CATCH { default {
                my $jcaughtN73304 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73304, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73304;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('error', 'InitInfo', 'updateIfNeeded()', $e);
            }
            return;
                } else {
                    JR.throw($jcaughtN73304);
                }
            } }
        }
    }
    method isTesting_0() {
        {
            self.updateIfNeeded_0();
            return JR.c('org::allbinary::logic::java::bool::BooleanUtil').getInstance_0().getFromString_1($!jf_testing);
            CATCH { default {
                my $jcaughtN73549 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73549, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73549;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('error', 'InitInfo', 'updateIfNeeded()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73549);
                }
            } }
        }
    }
    method getTesting_0() {
        self.updateIfNeeded_0();
        return $!jf_testing;
    }
    method getTestHtmlPath_0() {
        self.updateIfNeeded_0();
        if ((($!jf_testHtmlPath).defined)) {
            return $!jf_testHtmlPath.toString_0();
        } else {
            return Any;
        }
    }
    method getMainPath_0() {
        self.updateIfNeeded_0();
        if ((($!jf_mainPath).defined)) {
            return $!jf_mainPath.toString_0();
        } else {
            return Any;
        }
    }
    method setTesting_1($value is copy) {
        $!jf_testing = $value;
    }
    method setTestHtmlPath_1($value is copy) {
        $!jf_testHtmlPath = $value;
    }
    method setMainPath_1($value is copy) {
        $!jf_mainPath = $value;
    }
    method isMainPathValid_1($abPath is copy) {
        return True;
    }
    method isTestHtmlPathValid_1($abPath is copy) {
        return True;
    }
    method isTestingValid_1($testing is copy) {
        return JR.c('org::allbinary::logic::java::bool::BooleanUtil').getInstance_0().isStringBoolean_1($testing);
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2($!jf_TESTING, self.getTesting_0());
        $hashMap.put_2($!jf_MAINPATH, self.getMainPath_0());
        $hashMap.put_2($!jf_TESTHTMLPATH, self.getTestHtmlPath_0());
        return $hashMap;
    }
}


JR.register('org::allbinary::business::init::InitInfo', org::allbinary::business::init::InitInfo);

