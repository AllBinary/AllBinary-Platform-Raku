# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_HelperFactory;

class admin::taghelpers::HelperFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_HelperFactory or admin::taghelpers::HelperFactory.jclinit; }

    method jclinit() {
        return if $jci_HelperFactory;
        $jci_HelperFactory = True;
    }

    method initFields_HelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_HelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_HelperFactory();
        self;
    }
    multi method getInstance_5($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $factoryName is copy where { !.defined || $_ ~~ Str }, $className is copy where { !.defined || $_ ~~ Str }, $hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        $jci_HelperFactory or admin::taghelpers::HelperFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $params = JR.newArray(2, Any);
            my $classes = JR.newArray(2, Any);
            my $abeFactory = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0();
            $classes[0] = JR.getClass($hashMap);
            $classes[1] = $abeFactory.getClass_2($abeClientInformation, 'javax.servlet.http.HttpServletRequest');
            $params[0] = $hashMap;
            $params[1] = $httpServletRequest;
            my $anyType = $abeFactory.getInstance_4($abeClientInformation, $className, $classes, $params);
            return $anyType;
            CATCH { default {
                my $jcaughtN69417 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69417, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69417;
            my $error = (JR.s((JR.s((JR.s('Failed To Get Instance Args: HashMap=') ~ JR.s($hashMap.toString_0()))) ~ JR.s(' HttpServletRequest='))) ~ JR.str($httpServletRequest));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $logUtil.put_4($error, (JR.s($factoryName) ~ JR.s('->HelperFactory')), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN69417, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69417;
            my $error = 'Failed To Get Instance';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $logUtil.put_4($error, (JR.s($factoryName) ~ JR.s('->HelperFactory')), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69417);
                }
            } }
        }
    }
    multi method getInstance_5($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $factoryName is copy where { !.defined || $_ ~~ Str }, $className is copy where { !.defined || $_ ~~ Str }, $hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        $jci_HelperFactory or admin::taghelpers::HelperFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $params = JR.newArray(2, Any);
            my $classes = JR.newArray(2, Any);
            my $abeFactory = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0();
            $classes[0] = JR.getClass($hashMap);
            $classes[1] = $abeFactory.getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params[0] = $hashMap;
            $params[1] = $pageContext;
            my $anyType = $abeFactory.getInstance_4($abeClientInformation, $className, $classes, $params);
            return $anyType;
            CATCH { default {
                my $jcaughtN70518 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70518, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70518;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $error = (JR.s((JR.s((JR.s('Failed To Get Instance Args: HashMap=') ~ JR.s($hashMap.toString_0()))) ~ JR.s(' PageContext='))) ~ JR.str($pageContext));
                $logUtil.put_4($error, (JR.s($factoryName) ~ JR.s('->HelperFactory')), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70518, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70518;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, (JR.s($factoryName) ~ JR.s('->HelperFactory')), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70518);
                }
            } }
        }
    }
    method getInstance_6($abeClientInformation is copy, $factoryName is copy, $className is copy, $hashMap is copy, $specialhashMap is copy, $pageContext is copy) {
        $jci_HelperFactory or admin::taghelpers::HelperFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $params = JR.newArray(3, Any);
            my $classes = JR.newArray(3, Any);
            my $abeFactory = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0();
            $classes[0] = JR.getClass($hashMap);
            $classes[1] = JR.getClass($specialhashMap);
            $classes[2] = $abeFactory.getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params[0] = $hashMap;
            $params[1] = $specialhashMap;
            $params[2] = $pageContext;
            my $anyType = $abeFactory.getInstance_4($abeClientInformation, $className, $classes, $params);
            return $anyType;
            CATCH { default {
                my $jcaughtN71646 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71646, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71646;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $error = (JR.s((JR.s((JR.s('Failed To Get Instance Args: HashMap=') ~ JR.s($hashMap.toString_0()))) ~ JR.s(' PageContext='))) ~ JR.str($pageContext));
                $logUtil.put_4($error, (JR.s($factoryName) ~ JR.s('->HelperFactory')), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71646, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71646;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, (JR.s($factoryName) ~ JR.s('->HelperFactory')), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71646);
                }
            } }
        }
    }
    method getInstance_3($abeClientInformation is copy, $factoryName is copy, $className is copy) {
        $jci_HelperFactory or admin::taghelpers::HelperFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $anyType = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_2($abeClientInformation, $className);
            return $anyType;
            CATCH { default {
                my $jcaughtN72884 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72884, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72884;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, (JR.s($factoryName) ~ JR.s('->HelperFactory')), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN72884, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72884;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, (JR.s($factoryName) ~ JR.s('->HelperFactory')), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72884);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::HelperFactory', admin::taghelpers::HelperFactory);

