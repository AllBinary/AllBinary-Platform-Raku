# Generated Code Do Not Modify
# package tags.admin.customizers
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_ViewCustomizersTag;

class tags::admin::customizers::ViewCustomizersTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_ViewCustomizersTag or tags::admin::customizers::ViewCustomizersTag.jclinit; }

    method jclinit() {
        return if $jci_ViewCustomizersTag;
        $jci_ViewCustomizersTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_ViewCustomizersTag() {
        self;
    }
    method jinit_ViewCustomizersTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_ViewCustomizersTag();
        self;
    }
    method doStartTag_0() {
        {
            self.setName_1('Add Validation Customizers View');
            self.setObjectFile_1('views.admin.customizers.CustomizersValidationView');
            return self.tags::StoreValidationTransformTag::doStartTag_0();
            CATCH { default {
                my $jcaughtN67019 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67019, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67019;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67019);
                }
            } }
        }
    }
}


JR.register('tags::admin::customizers::ViewCustomizersTag', tags::admin::customizers::ViewCustomizersTag);

