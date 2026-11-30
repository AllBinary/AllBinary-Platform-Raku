# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_LogTag;

class admin::tags::LogTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_LogTag or admin::tags::LogTag.jclinit; }

    method jclinit() {
        return if $jci_LogTag;
        $jci_LogTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_LogTag() {
        self;
    }
    method jinit_LogTag_0() {
        self.jinit_TableTag_0();
        self.initFields_LogTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::LogHelperFactory').new.jinit_LogHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::LogHelperFactory').new.jinit_LogHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::LogTag', admin::tags::LogTag);

