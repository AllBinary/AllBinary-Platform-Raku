# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_PermissionItemsRequestHelperFactory;
my $jsf_PermissionItemsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.PermissionItemsRequestHelper';
my $jsf_PermissionItemsRequestHelperFactory__FACTORYNAME = 'PermissionItemsRequestHelperFactory';

class admin::taghelpers::PermissionItemsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_PermissionItemsRequestHelperFactory or admin::taghelpers::PermissionItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PermissionItemsRequestHelperFactory;
        $jci_PermissionItemsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_PermissionItemsRequestHelperFactory or admin::taghelpers::PermissionItemsRequestHelperFactory.jclinit; $jsf_PermissionItemsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_PermissionItemsRequestHelperFactory or admin::taghelpers::PermissionItemsRequestHelperFactory.jclinit; $jsf_PermissionItemsRequestHelperFactory__FACTORYNAME }

    method initFields_PermissionItemsRequestHelperFactory() {
        self;
    }
    method jinit_PermissionItemsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_PermissionItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_PermissionItemsRequestHelperFactory__FACTORYNAME, $jsf_PermissionItemsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::PermissionItemsRequestHelperFactory', admin::taghelpers::PermissionItemsRequestHelperFactory);

