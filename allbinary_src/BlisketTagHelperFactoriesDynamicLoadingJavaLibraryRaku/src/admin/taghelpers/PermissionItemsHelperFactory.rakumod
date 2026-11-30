# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_PermissionItemsHelperFactory;
my $jsf_PermissionItemsHelperFactory__CLASSNAME = 'admin.taghelpers.PermissionItemsHelper';
my $jsf_PermissionItemsHelperFactory__FACTORYNAME = 'PermissionItemsHelperFactory';

class admin::taghelpers::PermissionItemsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_PermissionItemsHelperFactory or admin::taghelpers::PermissionItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PermissionItemsHelperFactory;
        $jci_PermissionItemsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_PermissionItemsHelperFactory or admin::taghelpers::PermissionItemsHelperFactory.jclinit; $jsf_PermissionItemsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_PermissionItemsHelperFactory or admin::taghelpers::PermissionItemsHelperFactory.jclinit; $jsf_PermissionItemsHelperFactory__FACTORYNAME }

    method initFields_PermissionItemsHelperFactory() {
        self;
    }
    method jinit_PermissionItemsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_PermissionItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_PermissionItemsHelperFactory__FACTORYNAME, $jsf_PermissionItemsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::PermissionItemsHelperFactory', admin::taghelpers::PermissionItemsHelperFactory);

