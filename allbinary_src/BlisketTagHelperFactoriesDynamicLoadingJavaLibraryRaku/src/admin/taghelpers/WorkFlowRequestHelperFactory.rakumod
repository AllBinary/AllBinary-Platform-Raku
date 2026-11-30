# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_WorkFlowRequestHelperFactory;
my $jsf_WorkFlowRequestHelperFactory__CLASSNAME = 'admin.taghelpers.WorkFlowHelper';
my $jsf_WorkFlowRequestHelperFactory__FACTORYNAME = 'WorkFlowHelperFactory';

class admin::taghelpers::WorkFlowRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_WorkFlowRequestHelperFactory or admin::taghelpers::WorkFlowRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowRequestHelperFactory;
        $jci_WorkFlowRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_WorkFlowRequestHelperFactory or admin::taghelpers::WorkFlowRequestHelperFactory.jclinit; $jsf_WorkFlowRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_WorkFlowRequestHelperFactory or admin::taghelpers::WorkFlowRequestHelperFactory.jclinit; $jsf_WorkFlowRequestHelperFactory__FACTORYNAME }

    method initFields_WorkFlowRequestHelperFactory() {
        self;
    }
    method jinit_WorkFlowRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_WorkFlowRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_WorkFlowRequestHelperFactory__FACTORYNAME, $jsf_WorkFlowRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::WorkFlowRequestHelperFactory', admin::taghelpers::WorkFlowRequestHelperFactory);

