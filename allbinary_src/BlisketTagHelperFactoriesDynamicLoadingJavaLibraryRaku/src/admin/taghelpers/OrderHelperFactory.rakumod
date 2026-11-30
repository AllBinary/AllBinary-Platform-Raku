# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_OrderHelperFactory;
my $jsf_OrderHelperFactory__CLASSNAME = 'admin.taghelpers.OrderHelper';
my $jsf_OrderHelperFactory__FACTORYNAME = 'OrderHelperFactory';

class admin::taghelpers::OrderHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_OrderHelperFactory or admin::taghelpers::OrderHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderHelperFactory;
        $jci_OrderHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_OrderHelperFactory or admin::taghelpers::OrderHelperFactory.jclinit; $jsf_OrderHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_OrderHelperFactory or admin::taghelpers::OrderHelperFactory.jclinit; $jsf_OrderHelperFactory__FACTORYNAME }

    method initFields_OrderHelperFactory() {
        self;
    }
    method jinit_OrderHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_OrderHelperFactory__FACTORYNAME, $jsf_OrderHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::OrderHelperFactory', admin::taghelpers::OrderHelperFactory);

