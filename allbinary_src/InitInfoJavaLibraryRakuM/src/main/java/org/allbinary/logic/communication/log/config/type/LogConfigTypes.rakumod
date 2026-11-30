# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigTypes;
my $jsf_LogConfigTypes__JSP_ERROR_NO_FUNCTION = 'in JSP Not In Function';
my $jsf_LogConfigTypes__LOGGING = Any;

class org::allbinary::logic::communication::log::config::type::LogConfigTypes is java::lang::Object {

    submethod TWEAK() { $jci_LogConfigTypes or org::allbinary::logic::communication::log::config::type::LogConfigTypes.jclinit; }

    method jclinit() {
        return if $jci_LogConfigTypes;
        $jci_LogConfigTypes = True;
        $jsf_LogConfigTypes__LOGGING = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').init_0();
    }
    method jsget_JSP_ERROR_NO_FUNCTION() is rw { $jci_LogConfigTypes or org::allbinary::logic::communication::log::config::type::LogConfigTypes.jclinit; $jsf_LogConfigTypes__JSP_ERROR_NO_FUNCTION }
    method jsget_LOGGING() is rw { $jci_LogConfigTypes or org::allbinary::logic::communication::log::config::type::LogConfigTypes.jclinit; $jsf_LogConfigTypes__LOGGING }

    method initFields_LogConfigTypes() {
        self;
    }
    
    method jinit_LogConfigTypes_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigTypes();
        self;
    }
    method init_0() {
        $jci_LogConfigTypes or org::allbinary::logic::communication::log::config::type::LogConfigTypes.jclinit;
        {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Initialize LogconfigTypes', 'LogConfigTypes', 'init()');
            JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0();
            my $loggingInitInfo = JR.c('org::allbinary::logic::communication::log::config::LoggingInitInfo').new.jinit_LoggingInitInfo_0();
            my $logConfigTypeVector = $loggingInitInfo.getTypeList_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Number Of Log Configs: ') ~ JR.str($loggingInitInfo.getNumberOfLogConfigs_0())), 'LogConfigTypes', 'init()');
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Number Of Log Config Type Names: ') ~ JR.str($logConfigTypeVector.size_0())), 'LogConfigTypes', 'init()');
            $jsf_LogConfigTypes__LOGGING.addAllList_1($logConfigTypeVector);
            $jsf_LogConfigTypes__LOGGING.add_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_NETBEANS_MODULE);
            CATCH { default {
                my $jcaughtN68328 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68328, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68328;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putSE_4('Unable to initialize LogConfigTypes', 'LogConfigTypes', 'init()', $e);
                } else {
                    JR.throw($jcaughtN68328);
                }
            } }
        }
    }
    method getInstance_1($node is copy) {
        $jci_LogConfigTypes or org::allbinary::logic::communication::log::config::type::LogConfigTypes.jclinit;
        my $nameValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeData').getInstance_0().jf_NAME, $node.getChildNodes_0());
        my $name = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($nameValueNode);
        my $descriptionValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeData').getInstance_0().jf_DESCRIPTION, $node.getChildNodes_0());
        if ((($descriptionValueNode).defined)) {
            my $description = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($descriptionValueNode);
        }
        my $availableLogConfigTypes = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').jsget_availableLogConfigTypes;
        my $size = $availableLogConfigTypes.size_0();
        my $logConfigType = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $logConfigType = $availableLogConfigTypes.get_1($index);
            if (($logConfigType.getName_0().compareTo_1($name) == 0)) {
                return $logConfigType;
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such LogConfigType: ') ~ JR.s($name))));
    }
}


JR.register('org::allbinary::logic::communication::log::config::type::LogConfigTypes', org::allbinary::logic::communication::log::config::type::LogConfigTypes);

