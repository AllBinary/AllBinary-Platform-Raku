# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
my $jci_DbWorkFlowFactory;
my $jsf_DbWorkFlowFactory__instance = Any;

class org::allbinary::logic::control::workflow::DbWorkFlowFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DbWorkFlowFactory or org::allbinary::logic::control::workflow::DbWorkFlowFactory.jclinit; }

    method jclinit() {
        return if $jci_DbWorkFlowFactory;
        $jci_DbWorkFlowFactory = True;
        $jsf_DbWorkFlowFactory__instance = JR.c('org::allbinary::logic::control::workflow::DbWorkFlowFactory').new.jinit_DbWorkFlowFactory_0();
    }
    method jsget_instance() is rw { $jci_DbWorkFlowFactory or org::allbinary::logic::control::workflow::DbWorkFlowFactory.jclinit; $jsf_DbWorkFlowFactory__instance }

    method initFields_DbWorkFlowFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_DbWorkFlowFactory or org::allbinary::logic::control::workflow::DbWorkFlowFactory.jclinit;
        return $jsf_DbWorkFlowFactory__instance;
    }
    method jinit_DbWorkFlowFactory_0() {
        self.jinit_Object_0();
        self.initFields_DbWorkFlowFactory();
        self;
    }
    method getInstance_2($abeClientInformation is copy, $hashMap is copy) {
        {
            my $className = $hashMap.get_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME);
            my $params = JR.newArray(1, Any);
            my $classes = JR.newArray(1, Any);
            $classes[0] = JR.getClass($hashMap);
            $params[0] = $hashMap;
            my $anyType = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_4($abeClientInformation, $className, $classes, $params);
            return JR.c('org::allbinary::logic::control::workflow::WorkFlowWrapper').new.jinit_WorkFlowWrapper_1($anyType);
            CATCH { default {
                my $jcaughtN69669 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69669, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69669;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getInstance(HashMap)', $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN69669, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69669;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getInstance(HashMap)', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69669);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::control::workflow::DbWorkFlowFactory', org::allbinary::logic::control::workflow::DbWorkFlowFactory);

