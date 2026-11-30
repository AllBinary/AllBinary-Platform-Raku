# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_OrderHistoryRequestHelperFactory;
my $jsf_OrderHistoryRequestHelperFactory__CLASSNAME = 'admin.taghelpers.OrderHistoryRequestHelper';
my $jsf_OrderHistoryRequestHelperFactory__FACTORYNAME = 'OrderHistoryRequestHelperFactory';

class admin::taghelpers::OrderHistoryRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_OrderHistoryRequestHelperFactory or admin::taghelpers::OrderHistoryRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryRequestHelperFactory;
        $jci_OrderHistoryRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_OrderHistoryRequestHelperFactory or admin::taghelpers::OrderHistoryRequestHelperFactory.jclinit; $jsf_OrderHistoryRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_OrderHistoryRequestHelperFactory or admin::taghelpers::OrderHistoryRequestHelperFactory.jclinit; $jsf_OrderHistoryRequestHelperFactory__FACTORYNAME }

    method initFields_OrderHistoryRequestHelperFactory() {
        self;
    }
    method jinit_OrderHistoryRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderHistoryRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_OrderHistoryRequestHelperFactory__FACTORYNAME, $jsf_OrderHistoryRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::OrderHistoryRequestHelperFactory', admin::taghelpers::OrderHistoryRequestHelperFactory);

