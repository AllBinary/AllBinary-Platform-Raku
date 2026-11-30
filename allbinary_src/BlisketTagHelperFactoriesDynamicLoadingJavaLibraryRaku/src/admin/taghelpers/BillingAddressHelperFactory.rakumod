# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_BillingAddressHelperFactory;
my $jsf_BillingAddressHelperFactory__CLASSNAME = 'admin.taghelpers.BillingAddressHelper';
my $jsf_BillingAddressHelperFactory__FACTORYNAME = 'BillingAddressHelperFactory';

class admin::taghelpers::BillingAddressHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_BillingAddressHelperFactory or admin::taghelpers::BillingAddressHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BillingAddressHelperFactory;
        $jci_BillingAddressHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_BillingAddressHelperFactory or admin::taghelpers::BillingAddressHelperFactory.jclinit; $jsf_BillingAddressHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_BillingAddressHelperFactory or admin::taghelpers::BillingAddressHelperFactory.jclinit; $jsf_BillingAddressHelperFactory__FACTORYNAME }

    method initFields_BillingAddressHelperFactory() {
        self;
    }
    method jinit_BillingAddressHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_BillingAddressHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_BillingAddressHelperFactory__FACTORYNAME, $jsf_BillingAddressHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::BillingAddressHelperFactory', admin::taghelpers::BillingAddressHelperFactory);

