# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_AdminConfigurationTag;

class admin::tags::AdminConfigurationTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_AdminConfigurationTag or admin::tags::AdminConfigurationTag.jclinit; }

    method jclinit() {
        return if $jci_AdminConfigurationTag;
        $jci_AdminConfigurationTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_AdminConfigurationTag() {
        self;
    }
    method jinit_AdminConfigurationTag_0() {
        self.jinit_TableTag_0();
        self.initFields_AdminConfigurationTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::AdminConfigurationHelperFactory').new.jinit_AdminConfigurationHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::AdminConfigurationRequestHelperFactory').new.jinit_AdminConfigurationRequestHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::AdminConfigurationTag', admin::tags::AdminConfigurationTag);

