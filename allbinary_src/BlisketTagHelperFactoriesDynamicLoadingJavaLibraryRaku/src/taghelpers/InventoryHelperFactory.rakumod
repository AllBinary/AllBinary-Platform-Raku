# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventoryHelperFactory;
my $jsf_InventoryHelperFactory__CLASSNAME = 'taghelpers.InventoryHelper';
my $jsf_InventoryHelperFactory__FACTORYNAME = 'taghelpers.InventoryHelperFactory';

class taghelpers::InventoryHelperFactory is java::lang::Object {

    submethod TWEAK() { $jci_InventoryHelperFactory or taghelpers::InventoryHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_InventoryHelperFactory;
        $jci_InventoryHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_InventoryHelperFactory or taghelpers::InventoryHelperFactory.jclinit; $jsf_InventoryHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_InventoryHelperFactory or taghelpers::InventoryHelperFactory.jclinit; $jsf_InventoryHelperFactory__FACTORYNAME }

    method initFields_InventoryHelperFactory() {
        self;
    }
    method jinit_InventoryHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_InventoryHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        $jci_InventoryHelperFactory or taghelpers::InventoryHelperFactory.jclinit;
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_InventoryHelperFactory__FACTORYNAME, $jsf_InventoryHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('taghelpers::InventoryHelperFactory', taghelpers::InventoryHelperFactory);

