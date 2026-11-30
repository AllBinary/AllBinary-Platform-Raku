# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_StoreFrontHelperFactory;
my $jsf_StoreFrontHelperFactory__CLASSNAME = 'admin.taghelpers.StoreFrontHelper';
my $jsf_StoreFrontHelperFactory__FACTORYNAME = 'StoreFrontHelperFactory';

class admin::taghelpers::StoreFrontHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_StoreFrontHelperFactory or admin::taghelpers::StoreFrontHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontHelperFactory;
        $jci_StoreFrontHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_StoreFrontHelperFactory or admin::taghelpers::StoreFrontHelperFactory.jclinit; $jsf_StoreFrontHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_StoreFrontHelperFactory or admin::taghelpers::StoreFrontHelperFactory.jclinit; $jsf_StoreFrontHelperFactory__FACTORYNAME }

    method initFields_StoreFrontHelperFactory() {
        self;
    }
    method jinit_StoreFrontHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_StoreFrontHelperFactory__FACTORYNAME, $jsf_StoreFrontHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::StoreFrontHelperFactory', admin::taghelpers::StoreFrontHelperFactory);

