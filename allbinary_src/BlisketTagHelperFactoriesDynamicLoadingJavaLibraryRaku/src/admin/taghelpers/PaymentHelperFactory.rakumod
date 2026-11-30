# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_PaymentHelperFactory;
my $jsf_PaymentHelperFactory__CLASSNAME = 'admin.taghelpers.PaymentHelper';
my $jsf_PaymentHelperFactory__FACTORYNAME = 'PaymentHelperFactory';

class admin::taghelpers::PaymentHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_PaymentHelperFactory or admin::taghelpers::PaymentHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentHelperFactory;
        $jci_PaymentHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_PaymentHelperFactory or admin::taghelpers::PaymentHelperFactory.jclinit; $jsf_PaymentHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_PaymentHelperFactory or admin::taghelpers::PaymentHelperFactory.jclinit; $jsf_PaymentHelperFactory__FACTORYNAME }

    method initFields_PaymentHelperFactory() {
        self;
    }
    method jinit_PaymentHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_PaymentHelperFactory__FACTORYNAME, $jsf_PaymentHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::PaymentHelperFactory', admin::taghelpers::PaymentHelperFactory);

