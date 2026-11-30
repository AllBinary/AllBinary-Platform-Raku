# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_CustomItemsRequestHelperFactory;
my $jsf_CustomItemsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.CustomItemsRequestHelper';
my $jsf_CustomItemsRequestHelperFactory__FACTORYNAME = 'CustomItemsRequestHelperFactory';

class admin::taghelpers::CustomItemsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_CustomItemsRequestHelperFactory or admin::taghelpers::CustomItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomItemsRequestHelperFactory;
        $jci_CustomItemsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_CustomItemsRequestHelperFactory or admin::taghelpers::CustomItemsRequestHelperFactory.jclinit; $jsf_CustomItemsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_CustomItemsRequestHelperFactory or admin::taghelpers::CustomItemsRequestHelperFactory.jclinit; $jsf_CustomItemsRequestHelperFactory__FACTORYNAME }

    method initFields_CustomItemsRequestHelperFactory() {
        self;
    }
    method jinit_CustomItemsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_CustomItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_CustomItemsRequestHelperFactory__FACTORYNAME, $jsf_CustomItemsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::CustomItemsRequestHelperFactory', admin::taghelpers::CustomItemsRequestHelperFactory);

