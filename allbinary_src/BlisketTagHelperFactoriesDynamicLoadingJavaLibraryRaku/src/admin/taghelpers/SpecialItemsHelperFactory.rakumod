# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_SpecialItemsHelperFactory;
my $jsf_SpecialItemsHelperFactory__CLASSNAME = 'admin.taghelpers.SpecialItemsHelper';
my $jsf_SpecialItemsHelperFactory__FACTORYNAME = 'SpecialItemsHelperFactory';

class admin::taghelpers::SpecialItemsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_SpecialItemsHelperFactory or admin::taghelpers::SpecialItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_SpecialItemsHelperFactory;
        $jci_SpecialItemsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_SpecialItemsHelperFactory or admin::taghelpers::SpecialItemsHelperFactory.jclinit; $jsf_SpecialItemsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_SpecialItemsHelperFactory or admin::taghelpers::SpecialItemsHelperFactory.jclinit; $jsf_SpecialItemsHelperFactory__FACTORYNAME }

    method initFields_SpecialItemsHelperFactory() {
        self;
    }
    method jinit_SpecialItemsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_SpecialItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_SpecialItemsHelperFactory__FACTORYNAME, $jsf_SpecialItemsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::SpecialItemsHelperFactory', admin::taghelpers::SpecialItemsHelperFactory);

