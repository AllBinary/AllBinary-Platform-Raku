# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_StoreTagWorkFlowHelperFactory;
my $jsf_StoreTagWorkFlowHelperFactory__CLASSNAME = 'taghelpers.StoreTagWorkFlowHelper';
my $jsf_StoreTagWorkFlowHelperFactory__FACTORYNAME = 'taghelpers.StoreTagWorkFlowHelperFactory';

class taghelpers::StoreTagWorkFlowHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_StoreTagWorkFlowHelperFactory or taghelpers::StoreTagWorkFlowHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreTagWorkFlowHelperFactory;
        $jci_StoreTagWorkFlowHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_StoreTagWorkFlowHelperFactory or taghelpers::StoreTagWorkFlowHelperFactory.jclinit; $jsf_StoreTagWorkFlowHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_StoreTagWorkFlowHelperFactory or taghelpers::StoreTagWorkFlowHelperFactory.jclinit; $jsf_StoreTagWorkFlowHelperFactory__FACTORYNAME }

    method initFields_StoreTagWorkFlowHelperFactory() {
        self;
    }
    method jinit_StoreTagWorkFlowHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreTagWorkFlowHelperFactory();
        self;
    }
    method getInstance_2($propertiesHashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_StoreTagWorkFlowHelperFactory__FACTORYNAME, $jsf_StoreTagWorkFlowHelperFactory__CLASSNAME, $propertiesHashMap, $pageContext);
    }
}


JR.register('taghelpers::StoreTagWorkFlowHelperFactory', taghelpers::StoreTagWorkFlowHelperFactory);

