# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
my $jci_WorkFlowData;
my $jsf_WorkFlowData__instance = Any;

class org::allbinary::logic::control::workflow::WorkFlowData is java::lang::Object {
    has $.jf_WORKFLOWS is rw = Any;
    has $.jf_WORKFLOW is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_DATA is rw = Any;

    submethod TWEAK() { $jci_WorkFlowData or org::allbinary::logic::control::workflow::WorkFlowData.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowData;
        $jci_WorkFlowData = True;
        $jsf_WorkFlowData__instance = JR.c('org::allbinary::logic::control::workflow::WorkFlowData').new.jinit_WorkFlowData_0();
    }
    method jsget_instance() is rw { $jci_WorkFlowData or org::allbinary::logic::control::workflow::WorkFlowData.jclinit; $jsf_WorkFlowData__instance }

    method initFields_WorkFlowData() {
        $!jf_WORKFLOWS = 'WORKFLOWS';
        $!jf_WORKFLOW = 'WORKFLOW';
        $!jf_NAME = 'WORKFLOW_NAME';
        $!jf_DATA = 'WORKFLOW_DATA';
        self;
    }
    method getInstance_0() {
        $jci_WorkFlowData or org::allbinary::logic::control::workflow::WorkFlowData.jclinit;
        return $jsf_WorkFlowData__instance;
    }
    method jinit_WorkFlowData_0() {
        self.jinit_Object_0();
        self.initFields_WorkFlowData();
        self;
    }
}


JR.register('org::allbinary::logic::control::workflow::WorkFlowData', org::allbinary::logic::control::workflow::WorkFlowData);

