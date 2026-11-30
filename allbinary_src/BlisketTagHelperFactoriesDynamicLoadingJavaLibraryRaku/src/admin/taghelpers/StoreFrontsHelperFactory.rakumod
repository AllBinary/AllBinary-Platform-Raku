# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_StoreFrontsHelperFactory;
my $jsf_StoreFrontsHelperFactory__CLASSNAME = 'admin.taghelpers.StoreFrontsHelper';
my $jsf_StoreFrontsHelperFactory__FACTORYNAME = 'StoreFrontsHelperFactory';

class admin::taghelpers::StoreFrontsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_StoreFrontsHelperFactory or admin::taghelpers::StoreFrontsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontsHelperFactory;
        $jci_StoreFrontsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_StoreFrontsHelperFactory or admin::taghelpers::StoreFrontsHelperFactory.jclinit; $jsf_StoreFrontsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_StoreFrontsHelperFactory or admin::taghelpers::StoreFrontsHelperFactory.jclinit; $jsf_StoreFrontsHelperFactory__FACTORYNAME }

    method initFields_StoreFrontsHelperFactory() {
        self;
    }
    method jinit_StoreFrontsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_StoreFrontsHelperFactory__FACTORYNAME, $jsf_StoreFrontsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::StoreFrontsHelperFactory', admin::taghelpers::StoreFrontsHelperFactory);

