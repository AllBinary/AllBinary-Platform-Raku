# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_StoreFrontsRequestHelperFactory;
my $jsf_StoreFrontsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.StoreFrontsRequestHelper';
my $jsf_StoreFrontsRequestHelperFactory__FACTORYNAME = 'StoreFrontsRequestHelperFactory';

class admin::taghelpers::StoreFrontsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_StoreFrontsRequestHelperFactory or admin::taghelpers::StoreFrontsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontsRequestHelperFactory;
        $jci_StoreFrontsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_StoreFrontsRequestHelperFactory or admin::taghelpers::StoreFrontsRequestHelperFactory.jclinit; $jsf_StoreFrontsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_StoreFrontsRequestHelperFactory or admin::taghelpers::StoreFrontsRequestHelperFactory.jclinit; $jsf_StoreFrontsRequestHelperFactory__FACTORYNAME }

    method initFields_StoreFrontsRequestHelperFactory() {
        self;
    }
    method jinit_StoreFrontsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_StoreFrontsRequestHelperFactory__FACTORYNAME, $jsf_StoreFrontsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::StoreFrontsRequestHelperFactory', admin::taghelpers::StoreFrontsRequestHelperFactory);

