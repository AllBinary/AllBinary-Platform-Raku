# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_CustomItemsHelperFactory;
my $jsf_CustomItemsHelperFactory__CLASSNAME = 'admin.taghelpers.CustomItemsHelper';
my $jsf_CustomItemsHelperFactory__FACTORYNAME = 'CustomItemselperFactory';

class admin::taghelpers::CustomItemsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_CustomItemsHelperFactory or admin::taghelpers::CustomItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomItemsHelperFactory;
        $jci_CustomItemsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_CustomItemsHelperFactory or admin::taghelpers::CustomItemsHelperFactory.jclinit; $jsf_CustomItemsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_CustomItemsHelperFactory or admin::taghelpers::CustomItemsHelperFactory.jclinit; $jsf_CustomItemsHelperFactory__FACTORYNAME }

    method initFields_CustomItemsHelperFactory() {
        self;
    }
    method jinit_CustomItemsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_CustomItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_CustomItemsHelperFactory__FACTORYNAME, $jsf_CustomItemsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::CustomItemsHelperFactory', admin::taghelpers::CustomItemsHelperFactory);

