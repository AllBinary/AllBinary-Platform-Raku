# Generated Code Do Not Modify
# package tags.admin.storefront.statistics
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_StoreFrontStatisticsTag;

class tags::admin::storefront::statistics::StoreFrontStatisticsTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_StoreFrontStatisticsTag or tags::admin::storefront::statistics::StoreFrontStatisticsTag.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontStatisticsTag;
        $jci_StoreFrontStatisticsTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_StoreFrontStatisticsTag() {
        self;
    }
    method jinit_StoreFrontStatisticsTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_StoreFrontStatisticsTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    self.setName_1('Validation StoreFrontStatistics View');
                    self.setObjectFile_1('views.admin.storefront.statistics.ValidationStoreFrontStatisticsView');
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67441 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67441, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67441;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67441, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67441;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67441);
                }
            } }
        }
    }
}


JR.register('tags::admin::storefront::statistics::StoreFrontStatisticsTag', tags::admin::storefront::statistics::StoreFrontStatisticsTag);

