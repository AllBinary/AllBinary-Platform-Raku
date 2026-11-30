# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::ValidationTransformTag;
my $jci_StoreValidationTransformTag;

class tags::StoreValidationTransformTag is tags::ValidationTransformTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_storeName is rw = Any;

    submethod TWEAK() { $jci_StoreValidationTransformTag or tags::StoreValidationTransformTag.jclinit; }

    method jclinit() {
        return if $jci_StoreValidationTransformTag;
        $jci_StoreValidationTransformTag = True;
        tags::ValidationTransformTag.jclinit;
    }

    method initFields_StoreValidationTransformTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreValidationTransformTag_0() {
        self.jinit_ValidationTransformTag_0();
        self.initFields_StoreValidationTransformTag();
        self;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3('Tag Start', self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            return self.tags::ValidationTransformTag::doStartTag_0();
            CATCH { default {
                my $jcaughtN69157 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69157, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69157;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN69157);
                }
            } }
        }
    }
}


JR.register('tags::StoreValidationTransformTag', tags::StoreValidationTransformTag);

