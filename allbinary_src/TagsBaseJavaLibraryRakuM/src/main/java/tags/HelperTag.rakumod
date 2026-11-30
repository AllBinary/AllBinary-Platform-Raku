# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::PropertiesTag;
my $jci_HelperTag;

class tags::HelperTag is tags::PropertiesTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_tagHelperFactoryInterface is rw = Any;
    has $.jf_anyType is rw = Any;

    submethod TWEAK() { $jci_HelperTag or tags::HelperTag.jclinit; }

    method jclinit() {
        return if $jci_HelperTag;
        $jci_HelperTag = True;
        tags::PropertiesTag.jclinit;
    }

    method initFields_HelperTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_HelperTag_1($tagHelperFactoryInterface is copy) {
        self.jinit_PropertiesTag_0();
        self.initFields_HelperTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_tagHelperFactoryInterface = $tagHelperFactoryInterface;
        self;
    }
    method setHelper_0() {
        if ((!($!jf_anyType).defined)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3((JR.s("Creating TagHelper with: \n") ~ JR.s(self.getPropertiesHashMap_0().toString_0())), self, 'doStartTag');
            }
            $!jf_anyType = $!jf_tagHelperFactoryInterface.getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
        }
    }
    method getHelper_0() {
        return $!jf_anyType;
    }
    method doEndTag_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3('Tag Ended', self, 'doEndTag');
        }
        $!jf_anyType = Any;
        return self.tags::PropertiesTag::doEndTag_0();
    }
}


JR.register('tags::HelperTag', tags::HelperTag);

