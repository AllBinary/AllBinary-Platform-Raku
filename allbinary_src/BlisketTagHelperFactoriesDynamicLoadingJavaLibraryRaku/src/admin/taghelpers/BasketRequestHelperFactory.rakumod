# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_BasketRequestHelperFactory;
my $jsf_BasketRequestHelperFactory__CLASSNAME = 'admin.taghelpers.BasketRequestHelper';
my $jsf_BasketRequestHelperFactory__FACTORYNAME = 'BasketRequestHelperFactory';

class admin::taghelpers::BasketRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_BasketRequestHelperFactory or admin::taghelpers::BasketRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasketRequestHelperFactory;
        $jci_BasketRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_BasketRequestHelperFactory or admin::taghelpers::BasketRequestHelperFactory.jclinit; $jsf_BasketRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_BasketRequestHelperFactory or admin::taghelpers::BasketRequestHelperFactory.jclinit; $jsf_BasketRequestHelperFactory__FACTORYNAME }

    method initFields_BasketRequestHelperFactory() {
        self;
    }
    method jinit_BasketRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasketRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_BasketRequestHelperFactory__FACTORYNAME, $jsf_BasketRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::BasketRequestHelperFactory', admin::taghelpers::BasketRequestHelperFactory);

