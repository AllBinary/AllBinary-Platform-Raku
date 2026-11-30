# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_UpdateOrderTag;

class admin::tags::UpdateOrderTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_UpdateOrderTag or admin::tags::UpdateOrderTag.jclinit; }

    method jclinit() {
        return if $jci_UpdateOrderTag;
        $jci_UpdateOrderTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_UpdateOrderTag() {
        self;
    }
    method jinit_UpdateOrderTag_0() {
        self.jinit_TableTag_0();
        self.initFields_UpdateOrderTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::UpdateOrderHelperFactory').new.jinit_UpdateOrderHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::UpdateOrderHelperFactory').new.jinit_UpdateOrderHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::UpdateOrderTag', admin::tags::UpdateOrderTag);

