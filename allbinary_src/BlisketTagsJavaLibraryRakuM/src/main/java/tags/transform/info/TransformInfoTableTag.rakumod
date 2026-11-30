# Generated Code Do Not Modify
# package tags.transform.info
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_TransformInfoTableTag;

class tags::transform::info::TransformInfoTableTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_TransformInfoTableTag or tags::transform::info::TransformInfoTableTag.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoTableTag;
        $jci_TransformInfoTableTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_TransformInfoTableTag() {
        self;
    }
    method jinit_TransformInfoTableTag_0() {
        self.jinit_TableTag_0();
        self.initFields_TransformInfoTableTag();
        self.setTagHelperFactory_1(JR.c('taghelpers::transform::info::TransformInfoHelperFactory').new.jinit_TransformInfoHelperFactory_0());
        self;
    }
}


JR.register('tags::transform::info::TransformInfoTableTag', tags::transform::info::TransformInfoTableTag);

