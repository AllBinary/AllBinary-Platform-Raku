# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_SpecialItemsRequestHelperFactory;
my $jsf_SpecialItemsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.SpecialItemsRequestHelper';
my $jsf_SpecialItemsRequestHelperFactory__FACTORYNAME = 'SpecialItemsRequestHelperFactory';

class admin::taghelpers::SpecialItemsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_SpecialItemsRequestHelperFactory or admin::taghelpers::SpecialItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_SpecialItemsRequestHelperFactory;
        $jci_SpecialItemsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_SpecialItemsRequestHelperFactory or admin::taghelpers::SpecialItemsRequestHelperFactory.jclinit; $jsf_SpecialItemsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_SpecialItemsRequestHelperFactory or admin::taghelpers::SpecialItemsRequestHelperFactory.jclinit; $jsf_SpecialItemsRequestHelperFactory__FACTORYNAME }

    method initFields_SpecialItemsRequestHelperFactory() {
        self;
    }
    method jinit_SpecialItemsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_SpecialItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_SpecialItemsRequestHelperFactory__FACTORYNAME, $jsf_SpecialItemsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::SpecialItemsRequestHelperFactory', admin::taghelpers::SpecialItemsRequestHelperFactory);

