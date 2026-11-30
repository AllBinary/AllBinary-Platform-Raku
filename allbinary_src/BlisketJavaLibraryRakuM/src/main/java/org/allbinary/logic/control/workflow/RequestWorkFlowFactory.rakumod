# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
my $jci_RequestWorkFlowFactory;

class org::allbinary::logic::control::workflow::RequestWorkFlowFactory is java::lang::Object {

    submethod TWEAK() { $jci_RequestWorkFlowFactory or org::allbinary::logic::control::workflow::RequestWorkFlowFactory.jclinit; }

    method jclinit() {
        return if $jci_RequestWorkFlowFactory;
        $jci_RequestWorkFlowFactory = True;
    }

    method initFields_RequestWorkFlowFactory() {
        self;
    }
    method jinit_RequestWorkFlowFactory_0() {
        self.jinit_Object_0();
        self.initFields_RequestWorkFlowFactory();
        self;
    }
    method getInstance_4($request is copy, $response is copy, $servletConfig is copy, $servletContext is copy) {
        $jci_RequestWorkFlowFactory or org::allbinary::logic::control::workflow::RequestWorkFlowFactory.jclinit;
        my $httpRequest = $request;
        my $requestCommand = $httpRequest.getPathInfo_0();
        my $index = $requestCommand.indexOf_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        my $storeName = $requestCommand.substring_2(0, $index);
        my $requestName = $requestCommand.substring_2($index, $requestCommand.length_0());
        return JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().get_2($requestName, $storeName);
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        $jci_RequestWorkFlowFactory or org::allbinary::logic::control::workflow::RequestWorkFlowFactory.jclinit;
        my $workFlowName = $pageContext.getRequest_0().getParameter_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME);
        my $weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        my $storeName = $weblisketSession.getStoreName_0();
        return JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().get_2($workFlowName, $storeName);
    }
}


JR.register('org::allbinary::logic::control::workflow::RequestWorkFlowFactory', org::allbinary::logic::control::workflow::RequestWorkFlowFactory);

