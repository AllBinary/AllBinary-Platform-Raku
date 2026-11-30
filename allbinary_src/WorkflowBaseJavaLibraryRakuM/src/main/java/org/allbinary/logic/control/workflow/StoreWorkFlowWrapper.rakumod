# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::workflow::WorkFlowWrapper;
my $jci_StoreWorkFlowWrapper;

class org::allbinary::logic::control::workflow::StoreWorkFlowWrapper is org::allbinary::logic::control::workflow::WorkFlowWrapper {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StoreWorkFlowWrapper or org::allbinary::logic::control::workflow::StoreWorkFlowWrapper.jclinit; }

    method jclinit() {
        return if $jci_StoreWorkFlowWrapper;
        $jci_StoreWorkFlowWrapper = True;
        org::allbinary::logic::control::workflow::WorkFlowWrapper.jclinit;
    }

    method initFields_StoreWorkFlowWrapper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreWorkFlowWrapper_1($anyType is copy) {
        self.jinit_WorkFlowWrapper_1($anyType);
        self.initFields_StoreWorkFlowWrapper();
        self;
    }
    method getStoreName_0() {
        {
            my $helperClass = JR.getClass(self.getWorkFlowObject_0());
            my $method = $helperClass.getMethod_2('getStoreName', Any);
            my $result = $method.invoke_2(self.getWorkFlowObject_0(), Any);
            return $result;
            CATCH { default {
                my $jcaughtN69359 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69359, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69359;
            my $error = 'Reflection Exception';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getStoreName()', $e);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($error));
                } else {
                    JR.throw($jcaughtN69359);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::control::workflow::StoreWorkFlowWrapper', org::allbinary::logic::control::workflow::StoreWorkFlowWrapper);

