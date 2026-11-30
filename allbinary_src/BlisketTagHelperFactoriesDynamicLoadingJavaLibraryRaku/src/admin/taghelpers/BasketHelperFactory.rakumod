# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_BasketHelperFactory;
my $jsf_BasketHelperFactory__CLASSNAME = 'admin.taghelpers.BasketHelper';
my $jsf_BasketHelperFactory__FACTORYNAME = 'BasketHelperFactory';

class admin::taghelpers::BasketHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_BasketHelperFactory or admin::taghelpers::BasketHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasketHelperFactory;
        $jci_BasketHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_BasketHelperFactory or admin::taghelpers::BasketHelperFactory.jclinit; $jsf_BasketHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_BasketHelperFactory or admin::taghelpers::BasketHelperFactory.jclinit; $jsf_BasketHelperFactory__FACTORYNAME }

    method initFields_BasketHelperFactory() {
        self;
    }
    method jinit_BasketHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasketHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_BasketHelperFactory__FACTORYNAME, $jsf_BasketHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::BasketHelperFactory', admin::taghelpers::BasketHelperFactory);

