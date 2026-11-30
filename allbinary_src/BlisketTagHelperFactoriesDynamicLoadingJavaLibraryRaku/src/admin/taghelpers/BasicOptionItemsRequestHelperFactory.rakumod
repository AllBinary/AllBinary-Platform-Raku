# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_BasicOptionItemsRequestHelperFactory;
my $jsf_BasicOptionItemsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.BasicOptionItemsRequestHelper';
my $jsf_BasicOptionItemsRequestHelperFactory__FACTORYNAME = 'BasicOptionItemsRequestHelperFactory';

class admin::taghelpers::BasicOptionItemsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_BasicOptionItemsRequestHelperFactory or admin::taghelpers::BasicOptionItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicOptionItemsRequestHelperFactory;
        $jci_BasicOptionItemsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_BasicOptionItemsRequestHelperFactory or admin::taghelpers::BasicOptionItemsRequestHelperFactory.jclinit; $jsf_BasicOptionItemsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_BasicOptionItemsRequestHelperFactory or admin::taghelpers::BasicOptionItemsRequestHelperFactory.jclinit; $jsf_BasicOptionItemsRequestHelperFactory__FACTORYNAME }

    method initFields_BasicOptionItemsRequestHelperFactory() {
        self;
    }
    method jinit_BasicOptionItemsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicOptionItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_BasicOptionItemsRequestHelperFactory__FACTORYNAME, $jsf_BasicOptionItemsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::BasicOptionItemsRequestHelperFactory', admin::taghelpers::BasicOptionItemsRequestHelperFactory);

