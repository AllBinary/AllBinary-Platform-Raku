# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_PaymentProcessHelperFactory;
my $jsf_PaymentProcessHelperFactory__CLASSNAME = 'admin.taghelpers.PaymentProcessHelper';
my $jsf_PaymentProcessHelperFactory__FACTORYNAME = 'PaymentProcessFactory';

class admin::taghelpers::PaymentProcessHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_PaymentProcessHelperFactory or admin::taghelpers::PaymentProcessHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentProcessHelperFactory;
        $jci_PaymentProcessHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_PaymentProcessHelperFactory or admin::taghelpers::PaymentProcessHelperFactory.jclinit; $jsf_PaymentProcessHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_PaymentProcessHelperFactory or admin::taghelpers::PaymentProcessHelperFactory.jclinit; $jsf_PaymentProcessHelperFactory__FACTORYNAME }

    method initFields_PaymentProcessHelperFactory() {
        self;
    }
    method jinit_PaymentProcessHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentProcessHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_PaymentProcessHelperFactory__FACTORYNAME, $jsf_PaymentProcessHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::PaymentProcessHelperFactory', admin::taghelpers::PaymentProcessHelperFactory);

