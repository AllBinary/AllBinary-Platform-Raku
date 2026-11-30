# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_DownloadItemsTag;

class admin::tags::DownloadItemsTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_DownloadItemsTag or admin::tags::DownloadItemsTag.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemsTag;
        $jci_DownloadItemsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_DownloadItemsTag() {
        self;
    }
    method jinit_DownloadItemsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_DownloadItemsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::DownloadItemsHelperFactory').new.jinit_DownloadItemsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::DownloadItemsRequestHelperFactory').new.jinit_DownloadItemsRequestHelperFactory_0());
        self;
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    if (((((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_BACKUP) != 0) && (self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_RESTORE) != 0)) && (self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_CREATE) != 0)) && (self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DROP) != 0))) {
                        my $parentTag = self.getParent_0();
                        JR.c('admin::tags::ParentInventoryTagHelper').getInstance_0().isValid_2(self, $parentTag);
                        self.getPropertiesHashMap_0().put_2(JR.c('admin::tags::AbTagData').jsget_PARENT, $parentTag);
                    }
                    return self.admin::tags::TableTag::doStartTag_0();
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN68333 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68333, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68333;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN68333);
                }
            } }
        }
    }
}


JR.register('admin::tags::DownloadItemsTag', admin::tags::DownloadItemsTag);

