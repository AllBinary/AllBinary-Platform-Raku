# Generated Code Do Not Modify
# package tags.admin.storefront
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_StoreFrontTag;

class tags::admin::storefront::StoreFrontTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_StoreFrontTag or tags::admin::storefront::StoreFrontTag.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontTag;
        $jci_StoreFrontTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_StoreFrontTag() {
        self;
    }
    method jinit_StoreFrontTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_StoreFrontTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0)) {
                    self.setName_1('Add Validation StoreFront View');
                    self.setObjectFile_1('views.admin.storefront.AddValidationStoreFrontView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_EDIT) == 0)) {
                    self.setName_1('Edit Validation StoreFront View');
                    self.setObjectFile_1('views.admin.storefront.EditValidationStoreFrontView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_UPDATE) == 0)) {
                    self.setName_1('Update Validation StoreFront View');
                    self.setObjectFile_1('views.admin.storefront.UpdateValidationStoreFrontView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                    self.setName_1('Delete Validation StoreFront View');
                    self.setObjectFile_1('views.admin.storefront.DeleteValidationStoreFrontView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_BACKUP) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_RESTORE) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DROP) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_CREATE) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67436 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67436, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67436;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67436, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67436;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67436);
                }
            } }
        }
    }
}


JR.register('tags::admin::storefront::StoreFrontTag', tags::admin::storefront::StoreFrontTag);

