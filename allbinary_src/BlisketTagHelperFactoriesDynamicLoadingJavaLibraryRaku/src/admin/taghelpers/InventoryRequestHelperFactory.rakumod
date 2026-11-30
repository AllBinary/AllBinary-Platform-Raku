# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_InventoryRequestHelperFactory;
my $jsf_InventoryRequestHelperFactory__CLASSNAME = 'admin.taghelpers.InventoryRequestHelper';
my $jsf_InventoryRequestHelperFactory__FACTORYNAME = 'InventoryRequestHelperFactory';

class admin::taghelpers::InventoryRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_InventoryRequestHelperFactory or admin::taghelpers::InventoryRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_InventoryRequestHelperFactory;
        $jci_InventoryRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_InventoryRequestHelperFactory or admin::taghelpers::InventoryRequestHelperFactory.jclinit; $jsf_InventoryRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_InventoryRequestHelperFactory or admin::taghelpers::InventoryRequestHelperFactory.jclinit; $jsf_InventoryRequestHelperFactory__FACTORYNAME }

    method initFields_InventoryRequestHelperFactory() {
        self;
    }
    method jinit_InventoryRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_InventoryRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_InventoryRequestHelperFactory__FACTORYNAME, $jsf_InventoryRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::InventoryRequestHelperFactory', admin::taghelpers::InventoryRequestHelperFactory);

