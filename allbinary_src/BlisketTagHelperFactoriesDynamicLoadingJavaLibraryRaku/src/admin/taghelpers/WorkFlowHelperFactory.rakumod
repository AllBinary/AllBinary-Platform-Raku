# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_WorkFlowHelperFactory;
my $jsf_WorkFlowHelperFactory__CLASSNAME = 'admin.taghelpers.WorkFlowHelper';
my $jsf_WorkFlowHelperFactory__FACTORYNAME = 'WorkFlowHelperFactory';

class admin::taghelpers::WorkFlowHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_WorkFlowHelperFactory or admin::taghelpers::WorkFlowHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowHelperFactory;
        $jci_WorkFlowHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_WorkFlowHelperFactory or admin::taghelpers::WorkFlowHelperFactory.jclinit; $jsf_WorkFlowHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_WorkFlowHelperFactory or admin::taghelpers::WorkFlowHelperFactory.jclinit; $jsf_WorkFlowHelperFactory__FACTORYNAME }

    method initFields_WorkFlowHelperFactory() {
        self;
    }
    method jinit_WorkFlowHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_WorkFlowHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_WorkFlowHelperFactory__FACTORYNAME, $jsf_WorkFlowHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::WorkFlowHelperFactory', admin::taghelpers::WorkFlowHelperFactory);

