# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_PaymentTransactionResultTag;

class admin::tags::PaymentTransactionResultTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_PaymentTransactionResultTag or admin::tags::PaymentTransactionResultTag.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionResultTag;
        $jci_PaymentTransactionResultTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_PaymentTransactionResultTag() {
        self;
    }
    method jinit_PaymentTransactionResultTag_0() {
        self.jinit_TableTag_0();
        self.initFields_PaymentTransactionResultTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::PaymentTransactionResultHelperFactory').new.jinit_PaymentTransactionResultHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::PaymentTransactionResultHelperFactory').new.jinit_PaymentTransactionResultHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::PaymentTransactionResultTag', admin::tags::PaymentTransactionResultTag);

