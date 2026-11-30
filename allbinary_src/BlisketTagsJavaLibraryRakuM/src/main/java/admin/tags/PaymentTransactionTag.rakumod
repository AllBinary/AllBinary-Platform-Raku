# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_PaymentTransactionTag;

class admin::tags::PaymentTransactionTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_PaymentTransactionTag or admin::tags::PaymentTransactionTag.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionTag;
        $jci_PaymentTransactionTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_PaymentTransactionTag() {
        self;
    }
    method jinit_PaymentTransactionTag_0() {
        self.jinit_TableTag_0();
        self.initFields_PaymentTransactionTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::PaymentTransactionHelperFactory').new.jinit_PaymentTransactionHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::PaymentTransactionHelperFactory').new.jinit_PaymentTransactionHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::PaymentTransactionTag', admin::tags::PaymentTransactionTag);

