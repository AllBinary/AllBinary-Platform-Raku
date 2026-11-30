# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_PaymentTransactionHelperFactory;
my $jsf_PaymentTransactionHelperFactory__CLASSNAME = 'admin.taghelpers.PaymentTransactionHelper';
my $jsf_PaymentTransactionHelperFactory__FACTORYNAME = 'PaymentTransactionFactory';

class admin::taghelpers::PaymentTransactionHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_PaymentTransactionHelperFactory or admin::taghelpers::PaymentTransactionHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionHelperFactory;
        $jci_PaymentTransactionHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_PaymentTransactionHelperFactory or admin::taghelpers::PaymentTransactionHelperFactory.jclinit; $jsf_PaymentTransactionHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_PaymentTransactionHelperFactory or admin::taghelpers::PaymentTransactionHelperFactory.jclinit; $jsf_PaymentTransactionHelperFactory__FACTORYNAME }

    method initFields_PaymentTransactionHelperFactory() {
        self;
    }
    method jinit_PaymentTransactionHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentTransactionHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_PaymentTransactionHelperFactory__FACTORYNAME, $jsf_PaymentTransactionHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::PaymentTransactionHelperFactory', admin::taghelpers::PaymentTransactionHelperFactory);

