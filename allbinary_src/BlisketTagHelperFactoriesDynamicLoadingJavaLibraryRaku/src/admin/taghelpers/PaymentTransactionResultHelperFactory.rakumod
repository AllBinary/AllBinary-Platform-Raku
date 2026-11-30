# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_PaymentTransactionResultHelperFactory;
my $jsf_PaymentTransactionResultHelperFactory__CLASSNAME = 'admin.taghelpers.PaymentTransactionResultHelper';
my $jsf_PaymentTransactionResultHelperFactory__FACTORYNAME = 'PaymentTransactionResultFactory';

class admin::taghelpers::PaymentTransactionResultHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_PaymentTransactionResultHelperFactory or admin::taghelpers::PaymentTransactionResultHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionResultHelperFactory;
        $jci_PaymentTransactionResultHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_PaymentTransactionResultHelperFactory or admin::taghelpers::PaymentTransactionResultHelperFactory.jclinit; $jsf_PaymentTransactionResultHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_PaymentTransactionResultHelperFactory or admin::taghelpers::PaymentTransactionResultHelperFactory.jclinit; $jsf_PaymentTransactionResultHelperFactory__FACTORYNAME }

    method initFields_PaymentTransactionResultHelperFactory() {
        self;
    }
    method jinit_PaymentTransactionResultHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentTransactionResultHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_PaymentTransactionResultHelperFactory__FACTORYNAME, $jsf_PaymentTransactionResultHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::PaymentTransactionResultHelperFactory', admin::taghelpers::PaymentTransactionResultHelperFactory);

