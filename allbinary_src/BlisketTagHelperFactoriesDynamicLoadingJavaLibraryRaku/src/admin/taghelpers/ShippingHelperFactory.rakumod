# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_ShippingHelperFactory;
my $jsf_ShippingHelperFactory__CLASSNAME = 'admin.taghelpers.ShippingHelper';
my $jsf_ShippingHelperFactory__FACTORYNAME = 'ShippingHelperFactory';

class admin::taghelpers::ShippingHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_ShippingHelperFactory or admin::taghelpers::ShippingHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_ShippingHelperFactory;
        $jci_ShippingHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_ShippingHelperFactory or admin::taghelpers::ShippingHelperFactory.jclinit; $jsf_ShippingHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_ShippingHelperFactory or admin::taghelpers::ShippingHelperFactory.jclinit; $jsf_ShippingHelperFactory__FACTORYNAME }

    method initFields_ShippingHelperFactory() {
        self;
    }
    method jinit_ShippingHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_ShippingHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_ShippingHelperFactory__FACTORYNAME, $jsf_ShippingHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::ShippingHelperFactory', admin::taghelpers::ShippingHelperFactory);

