# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_ShippingAddressHelperFactory;
my $jsf_ShippingAddressHelperFactory__CLASSNAME = 'admin.taghelpers.ShippingAddressHelper';
my $jsf_ShippingAddressHelperFactory__FACTORYNAME = 'ShippingAddressHelperFactory';

class admin::taghelpers::ShippingAddressHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_ShippingAddressHelperFactory or admin::taghelpers::ShippingAddressHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressHelperFactory;
        $jci_ShippingAddressHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_ShippingAddressHelperFactory or admin::taghelpers::ShippingAddressHelperFactory.jclinit; $jsf_ShippingAddressHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_ShippingAddressHelperFactory or admin::taghelpers::ShippingAddressHelperFactory.jclinit; $jsf_ShippingAddressHelperFactory__FACTORYNAME }

    method initFields_ShippingAddressHelperFactory() {
        self;
    }
    method jinit_ShippingAddressHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_ShippingAddressHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_ShippingAddressHelperFactory__FACTORYNAME, $jsf_ShippingAddressHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::ShippingAddressHelperFactory', admin::taghelpers::ShippingAddressHelperFactory);

