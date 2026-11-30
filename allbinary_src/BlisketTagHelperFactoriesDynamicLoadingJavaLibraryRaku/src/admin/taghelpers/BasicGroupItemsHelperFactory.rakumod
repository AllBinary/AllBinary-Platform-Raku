# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_BasicGroupItemsHelperFactory;
my $jsf_BasicGroupItemsHelperFactory__CLASSNAME = 'admin.taghelpers.BasicGroupItemsHelper';
my $jsf_BasicGroupItemsHelperFactory__FACTORYNAME = 'BasicGroupItemsHelperFactory';

class admin::taghelpers::BasicGroupItemsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_BasicGroupItemsHelperFactory or admin::taghelpers::BasicGroupItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGroupItemsHelperFactory;
        $jci_BasicGroupItemsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_BasicGroupItemsHelperFactory or admin::taghelpers::BasicGroupItemsHelperFactory.jclinit; $jsf_BasicGroupItemsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_BasicGroupItemsHelperFactory or admin::taghelpers::BasicGroupItemsHelperFactory.jclinit; $jsf_BasicGroupItemsHelperFactory__FACTORYNAME }

    method initFields_BasicGroupItemsHelperFactory() {
        self;
    }
    method jinit_BasicGroupItemsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicGroupItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_BasicGroupItemsHelperFactory__FACTORYNAME, $jsf_BasicGroupItemsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::BasicGroupItemsHelperFactory', admin::taghelpers::BasicGroupItemsHelperFactory);

