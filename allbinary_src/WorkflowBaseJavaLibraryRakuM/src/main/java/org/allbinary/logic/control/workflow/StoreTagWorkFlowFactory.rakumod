# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreTagWorkFlowFactory;
my $jsf_StoreTagWorkFlowFactory__instance = Any;

class org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StoreTagWorkFlowFactory or org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreTagWorkFlowFactory;
        $jci_StoreTagWorkFlowFactory = True;
        $jsf_StoreTagWorkFlowFactory__instance = JR.c('org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory').new.jinit_StoreTagWorkFlowFactory_0();
    }
    method jsget_instance() is rw { $jci_StoreTagWorkFlowFactory or org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory.jclinit; $jsf_StoreTagWorkFlowFactory__instance }

    method initFields_StoreTagWorkFlowFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_StoreTagWorkFlowFactory or org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory.jclinit;
        return $jsf_StoreTagWorkFlowFactory__instance;
    }
    method jinit_StoreTagWorkFlowFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreTagWorkFlowFactory();
        self;
    }
    method getInstance_3($abeClientInformation is copy, $propertiesHashMap is copy, $pageContext is copy) {
        {
            my $workFlowClassName = $propertiesHashMap.get_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Creating WorkFlow: ');
                $stringBuffer.append_1($workFlowClassName);
                $stringBuffer.append_1('->');
                $stringBuffer.append_1(JR.getClass($jsf_StoreTagWorkFlowFactory__instance).getName_0());
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $commonStrings.jf_GET_INSTANCE);
            }
            my $params = JR.newArray(2, Any);
            my $classes = JR.newArray(2, Any);
            $classes[0] = JR.getClass($propertiesHashMap);
            $classes[1] = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params[0] = $propertiesHashMap;
            $params[1] = $pageContext;
            return JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_4($abeClientInformation, $workFlowClassName, $classes, $params);
            CATCH { default {
                my $jcaughtN69688 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69688, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69688;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $workFlowClassName = $propertiesHashMap.get_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME);
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Error Creating WorkFlow: ');
                $stringBuffer.append_1($workFlowClassName);
                $stringBuffer.append_1('->');
                $stringBuffer.append_1(JR.getClass($jsf_StoreTagWorkFlowFactory__instance).getName_0());
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN69688, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69688;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $workFlowClassName = $propertiesHashMap.get_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME);
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Error Creating WorkFlow: ');
                $stringBuffer.append_1($workFlowClassName);
                $stringBuffer.append_1('->');
                $stringBuffer.append_1(JR.getClass($jsf_StoreTagWorkFlowFactory__instance).getName_0());
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69688);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory', org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory);

