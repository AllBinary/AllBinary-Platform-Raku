# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
my $jci_NewWorkFlowFactory;
my $jsf_NewWorkFlowFactory__instance = Any;

class org::allbinary::logic::control::workflow::NewWorkFlowFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NewWorkFlowFactory or org::allbinary::logic::control::workflow::NewWorkFlowFactory.jclinit; }

    method jclinit() {
        return if $jci_NewWorkFlowFactory;
        $jci_NewWorkFlowFactory = True;
        $jsf_NewWorkFlowFactory__instance = JR.c('org::allbinary::logic::control::workflow::NewWorkFlowFactory').new.jinit_NewWorkFlowFactory_0();
    }
    method jsget_instance() is rw { $jci_NewWorkFlowFactory or org::allbinary::logic::control::workflow::NewWorkFlowFactory.jclinit; $jsf_NewWorkFlowFactory__instance }

    method initFields_NewWorkFlowFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_NewWorkFlowFactory or org::allbinary::logic::control::workflow::NewWorkFlowFactory.jclinit;
        return $jsf_NewWorkFlowFactory__instance;
    }
    method jinit_NewWorkFlowFactory_0() {
        self.jinit_Object_0();
        self.initFields_NewWorkFlowFactory();
        self;
    }
    method getInstance_3($abeClientInformation is copy, $hashMap is copy, $pageContext is copy) {
        {
            my $className = $hashMap.get_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME);
            my $params = JR.newArray(2, Any);
            my $classes = JR.newArray(2, Any);
            $classes[0] = JR.getClass($hashMap);
            $classes[1] = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params[0] = $hashMap;
            $params[1] = $pageContext;
            my $anyType = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_4($abeClientInformation, $className, $classes, $params);
            return JR.c('org::allbinary::logic::control::workflow::WorkFlowWrapper').new.jinit_WorkFlowWrapper_1($anyType);
            CATCH { default {
                my $jcaughtN69806 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69806, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69806;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getInstance(HashMap)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN69806, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69806;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getInstance(HashMap)', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69806);
                }
            } }
        }
    }
    method getInstance_2($abeClientInformation is copy, $className is copy) {
        {
            my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
            if (((($className).defined) && ($className.compareTo_1($stringUtil.jf_EMPTY_STRING) != 0))) {
                my $anyType = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_4($abeClientInformation, $className, Any, Any);
                return JR.c('org::allbinary::logic::control::workflow::WorkFlowWrapper').new.jinit_WorkFlowWrapper_1($anyType);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No WorkFlow ClassName'));
            }
            CATCH { default {
                my $jcaughtN70914 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70914, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70914;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70914, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70914;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70914);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::control::workflow::NewWorkFlowFactory', org::allbinary::logic::control::workflow::NewWorkFlowFactory);

