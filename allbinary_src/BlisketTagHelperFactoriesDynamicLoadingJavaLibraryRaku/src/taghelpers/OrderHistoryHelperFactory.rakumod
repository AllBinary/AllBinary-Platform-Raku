# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderHistoryHelperFactory;
my $jsf_OrderHistoryHelperFactory__CLASSNAME = 'taghelpers.OrderHistoryHelper';
my $jsf_OrderHistoryHelperFactory__FACTORYNAME = 'taghelpers.OrderHistoryHelperFactory';

class taghelpers::OrderHistoryHelperFactory is java::lang::Object {

    submethod TWEAK() { $jci_OrderHistoryHelperFactory or taghelpers::OrderHistoryHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryHelperFactory;
        $jci_OrderHistoryHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_OrderHistoryHelperFactory or taghelpers::OrderHistoryHelperFactory.jclinit; $jsf_OrderHistoryHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_OrderHistoryHelperFactory or taghelpers::OrderHistoryHelperFactory.jclinit; $jsf_OrderHistoryHelperFactory__FACTORYNAME }

    method initFields_OrderHistoryHelperFactory() {
        self;
    }
    method jinit_OrderHistoryHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderHistoryHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        $jci_OrderHistoryHelperFactory or taghelpers::OrderHistoryHelperFactory.jclinit;
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_OrderHistoryHelperFactory__FACTORYNAME, $jsf_OrderHistoryHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('taghelpers::OrderHistoryHelperFactory', taghelpers::OrderHistoryHelperFactory);

