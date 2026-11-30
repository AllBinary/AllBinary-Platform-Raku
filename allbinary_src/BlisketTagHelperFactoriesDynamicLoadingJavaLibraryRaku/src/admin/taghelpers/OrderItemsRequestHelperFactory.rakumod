# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_OrderItemsRequestHelperFactory;
my $jsf_OrderItemsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.OrderItemsRequestHelper';
my $jsf_OrderItemsRequestHelperFactory__FACTORYNAME = 'OrderItemsRequestHelperFactory';

class admin::taghelpers::OrderItemsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_OrderItemsRequestHelperFactory or admin::taghelpers::OrderItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderItemsRequestHelperFactory;
        $jci_OrderItemsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_OrderItemsRequestHelperFactory or admin::taghelpers::OrderItemsRequestHelperFactory.jclinit; $jsf_OrderItemsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_OrderItemsRequestHelperFactory or admin::taghelpers::OrderItemsRequestHelperFactory.jclinit; $jsf_OrderItemsRequestHelperFactory__FACTORYNAME }

    method initFields_OrderItemsRequestHelperFactory() {
        self;
    }
    method jinit_OrderItemsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_OrderItemsRequestHelperFactory__FACTORYNAME, $jsf_OrderItemsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::OrderItemsRequestHelperFactory', admin::taghelpers::OrderItemsRequestHelperFactory);

