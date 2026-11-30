# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CommandTag;
my $jci_PropertiesTag;

class tags::PropertiesTag is tags::CommandTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_PropertiesTag or tags::PropertiesTag.jclinit; }

    method jclinit() {
        return if $jci_PropertiesTag;
        $jci_PropertiesTag = True;
        tags::CommandTag.jclinit;
    }

    method initFields_PropertiesTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PropertiesTag_0() {
        self.jinit_CommandTag_0();
        self.initFields_PropertiesTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        self;
    }
    method getPropertiesHashMap_0() {
        return $!jf_propertiesHashMap;
    }
    method doEndTag_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3('Tag Ended', self, 'doEndTag');
        }
        $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        return self.jsget_EVAL_PAGE;
    }
}


JR.register('tags::PropertiesTag', tags::PropertiesTag);

