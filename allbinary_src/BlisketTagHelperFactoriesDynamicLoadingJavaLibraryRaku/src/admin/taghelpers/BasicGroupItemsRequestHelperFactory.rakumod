# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_BasicGroupItemsRequestHelperFactory;
my $jsf_BasicGroupItemsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.BasicGroupItemsRequestHelper';
my $jsf_BasicGroupItemsRequestHelperFactory__FACTORYNAME = 'BasicGroupItemsRequestHelperFactory';

class admin::taghelpers::BasicGroupItemsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_BasicGroupItemsRequestHelperFactory or admin::taghelpers::BasicGroupItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGroupItemsRequestHelperFactory;
        $jci_BasicGroupItemsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_BasicGroupItemsRequestHelperFactory or admin::taghelpers::BasicGroupItemsRequestHelperFactory.jclinit; $jsf_BasicGroupItemsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_BasicGroupItemsRequestHelperFactory or admin::taghelpers::BasicGroupItemsRequestHelperFactory.jclinit; $jsf_BasicGroupItemsRequestHelperFactory__FACTORYNAME }

    method initFields_BasicGroupItemsRequestHelperFactory() {
        self;
    }
    method jinit_BasicGroupItemsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicGroupItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_BasicGroupItemsRequestHelperFactory__FACTORYNAME, $jsf_BasicGroupItemsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::BasicGroupItemsRequestHelperFactory', admin::taghelpers::BasicGroupItemsRequestHelperFactory);

