# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_OrderItemsHelperFactory;
my $jsf_OrderItemsHelperFactory__CLASSNAME = 'admin.taghelpers.OrderItemsHelper';
my $jsf_OrderItemsHelperFactory__FACTORYNAME = 'OrderItemsHelperFactory';

class admin::taghelpers::OrderItemsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_OrderItemsHelperFactory or admin::taghelpers::OrderItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderItemsHelperFactory;
        $jci_OrderItemsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_OrderItemsHelperFactory or admin::taghelpers::OrderItemsHelperFactory.jclinit; $jsf_OrderItemsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_OrderItemsHelperFactory or admin::taghelpers::OrderItemsHelperFactory.jclinit; $jsf_OrderItemsHelperFactory__FACTORYNAME }

    method initFields_OrderItemsHelperFactory() {
        self;
    }
    method jinit_OrderItemsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_OrderItemsHelperFactory__FACTORYNAME, $jsf_OrderItemsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::OrderItemsHelperFactory', admin::taghelpers::OrderItemsHelperFactory);

