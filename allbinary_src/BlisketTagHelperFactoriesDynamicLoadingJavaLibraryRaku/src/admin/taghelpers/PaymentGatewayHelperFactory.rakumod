# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_PaymentGatewayHelperFactory;
my $jsf_PaymentGatewayHelperFactory__CLASSNAME = 'admin.taghelpers.PaymentGatewayHelper';
my $jsf_PaymentGatewayHelperFactory__FACTORYNAME = 'PaymentGatewayFactory';

class admin::taghelpers::PaymentGatewayHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_PaymentGatewayHelperFactory or admin::taghelpers::PaymentGatewayHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayHelperFactory;
        $jci_PaymentGatewayHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_PaymentGatewayHelperFactory or admin::taghelpers::PaymentGatewayHelperFactory.jclinit; $jsf_PaymentGatewayHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_PaymentGatewayHelperFactory or admin::taghelpers::PaymentGatewayHelperFactory.jclinit; $jsf_PaymentGatewayHelperFactory__FACTORYNAME }

    method initFields_PaymentGatewayHelperFactory() {
        self;
    }
    method jinit_PaymentGatewayHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_PaymentGatewayHelperFactory__FACTORYNAME, $jsf_PaymentGatewayHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::PaymentGatewayHelperFactory', admin::taghelpers::PaymentGatewayHelperFactory);

