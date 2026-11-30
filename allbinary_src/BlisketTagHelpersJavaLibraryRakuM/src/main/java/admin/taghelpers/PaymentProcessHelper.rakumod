# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_PaymentProcessHelper;

class admin::taghelpers::PaymentProcessHelper is admin::taghelpers::TagHelper {
    has $.jf_paymentProcessorComponent is rw = Any;

    submethod TWEAK() { $jci_PaymentProcessHelper or admin::taghelpers::PaymentProcessHelper.jclinit; }

    method jclinit() {
        return if $jci_PaymentProcessHelper;
        $jci_PaymentProcessHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_PaymentProcessHelper() {
        self;
    }
    method jinit_PaymentProcessHelper_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_PaymentProcessHelper();
        my $transformInfoInterface = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory').getInstance_2($propertiesHashMap, $pageContext);
        $!jf_paymentProcessorComponent = JR.c('views::admin::payment::PaymentProcessorComponent').new.jinit_PaymentProcessorComponent_1($transformInfoInterface);
        self;
    }
    method process_0() {
        return $!jf_paymentProcessorComponent.view_0();
    }
}


JR.register('admin::taghelpers::PaymentProcessHelper', admin::taghelpers::PaymentProcessHelper);

