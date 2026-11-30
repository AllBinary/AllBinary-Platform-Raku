# Generated Code Do Not Modify
# package workflows.template.data
use v6.d;
need JR;
need java::lang::Object;
need workflows::template::data::BasicWorkFlow;
need org::allbinary::logic::control::workflow::StoreWorkFlowInterface;
my $jci_BasicStoreWorkFlow;

class workflows::template::data::BasicStoreWorkFlow is workflows::template::data::BasicWorkFlow does org::allbinary::logic::control::workflow::StoreWorkFlowInterface {

    submethod TWEAK() { $jci_BasicStoreWorkFlow or workflows::template::data::BasicStoreWorkFlow.jclinit; }

    method jclinit() {
        return if $jci_BasicStoreWorkFlow;
        $jci_BasicStoreWorkFlow = True;
        workflows::template::data::BasicWorkFlow.jclinit;
    }

    method initFields_BasicStoreWorkFlow() {
        self;
    }
    method jinit_BasicStoreWorkFlow_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_BasicWorkFlow_2($propertiesHashMap, $pageContext);
        self.initFields_BasicStoreWorkFlow();
        self;
    }
    method getStoreName_0() {
        return self.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
    }
}


JR.register('workflows::template::data::BasicStoreWorkFlow', workflows::template::data::BasicStoreWorkFlow);

