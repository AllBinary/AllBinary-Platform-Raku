# Generated Code Do Not Modify
# package workflows.template.data
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::workflow::WorkFlowInterface;
my $jci_BasicWorkFlow;

class workflows::template::data::BasicWorkFlow is java::lang::Object does org::allbinary::logic::control::workflow::WorkFlowInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_validationDomNodeInterface is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;
    has $.jf_pageContext is rw = Any;

    submethod TWEAK() { $jci_BasicWorkFlow or workflows::template::data::BasicWorkFlow.jclinit; }

    method jclinit() {
        return if $jci_BasicWorkFlow;
        $jci_BasicWorkFlow = True;
    }

    method initFields_BasicWorkFlow() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_BasicWorkFlow_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_Object_0();
        self.initFields_BasicWorkFlow();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_WORKFLOW)) {
            $!jf_logUtil.putF_3((JR.s('Properties: ') ~ JR.s($propertiesHashMap.toString_0())), self, 'BasicWorkFlow()');
        }
        $!jf_propertiesHashMap = $propertiesHashMap;
        $!jf_pageContext = $pageContext;
        $!jf_validationDomNodeInterface = JR.c('org::allbinary::logic::visual::transform::TransformFactory').getInstance_0().getInstance_3($!jf_abeClientInformation, $propertiesHashMap, $pageContext);
        self;
    }
    method getName_0() {
        return self.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME);
    }
    method getPropertiesHashMap_0() {
        return $!jf_propertiesHashMap;
    }
    method getPageContext_0() {
        return $!jf_pageContext;
    }
    method process_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_WORKFLOW)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_PROCESS);
        }
        if ($!jf_validationDomNodeInterface.isValid_0().booleanValue_0()) {
            $!jf_pageContext.getOut_0().print_1($!jf_validationDomNodeInterface.view_0());
            return JR.c('java::lang::Integer').valueOf_1(JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE);
        } else {
            $!jf_pageContext.getOut_0().print_1($!jf_validationDomNodeInterface.validationInfo_0());
            return JR.c('java::lang::Integer').valueOf_1(JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_SKIP_BODY);
        }
    }
}


JR.register('workflows::template::data::BasicWorkFlow', workflows::template::data::BasicWorkFlow);

