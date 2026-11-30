# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::workflow::WorkFlowInterface;
my $jci_WorkFlowWrapper;

class org::allbinary::logic::control::workflow::WorkFlowWrapper is java::lang::Object does org::allbinary::logic::control::workflow::WorkFlowInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_anyType is rw = Any;

    submethod TWEAK() { $jci_WorkFlowWrapper or org::allbinary::logic::control::workflow::WorkFlowWrapper.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowWrapper;
        $jci_WorkFlowWrapper = True;
    }

    method initFields_WorkFlowWrapper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_WorkFlowWrapper_1($anyType is copy) {
        self.jinit_Object_0();
        self.initFields_WorkFlowWrapper();
        $!jf_anyType = $anyType;
        self;
    }
    method getWorkFlowObject_0() {
        return $!jf_anyType;
    }
    method getName_0() {
        {
            my $helperClass = JR.getClass($!jf_anyType);
            my $method = $helperClass.getMethod_2('getName', Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN69474 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69474, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69474;
            my $error = 'Reflection Exception';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getName()', $e);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($error));
                } else {
                    JR.throw($jcaughtN69474);
                }
            } }
        }
    }
    method getStoreName_0() {
        {
            my $helperClass = JR.getClass($!jf_anyType);
            my $method = $helperClass.getMethod_2('getStoreName', Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN69920 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69920, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69920;
            my $error = 'Reflection Exception';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getStoreName()', $e);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($error));
                } else {
                    JR.throw($jcaughtN69920);
                }
            } }
        }
    }
    method process_0() {
        {
            my $helperClass = JR.getClass($!jf_anyType);
            my $method = $helperClass.getMethod_2($!jf_commonStrings.jf_PROCESS, Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70366 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70366, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70366;
            my $error = 'Reflection Exception';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_PROCESS, $e);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($error));
                } else {
                    JR.throw($jcaughtN70366);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::control::workflow::WorkFlowWrapper', org::allbinary::logic::control::workflow::WorkFlowWrapper);

