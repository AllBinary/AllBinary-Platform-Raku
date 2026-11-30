# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_InventoryHelperFactory;
my $jsf_InventoryHelperFactory__CLASSNAME = 'admin.taghelpers.InventoryHelper';
my $jsf_InventoryHelperFactory__FACTORYNAME = 'InventoryHelperFactory';

class admin::taghelpers::InventoryHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_InventoryHelperFactory or admin::taghelpers::InventoryHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_InventoryHelperFactory;
        $jci_InventoryHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_InventoryHelperFactory or admin::taghelpers::InventoryHelperFactory.jclinit; $jsf_InventoryHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_InventoryHelperFactory or admin::taghelpers::InventoryHelperFactory.jclinit; $jsf_InventoryHelperFactory__FACTORYNAME }

    method initFields_InventoryHelperFactory() {
        self;
    }
    method jinit_InventoryHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_InventoryHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_InventoryHelperFactory__FACTORYNAME, $jsf_InventoryHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::InventoryHelperFactory', admin::taghelpers::InventoryHelperFactory);

