# Generated Code Do Not Modify
# package workflows.template.data
use v6.d;
need JR;
need java::lang::Object;
my $jci_Properties;

class workflows::template::data::Properties is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_Properties or workflows::template::data::Properties.jclinit; }

    method jclinit() {
        return if $jci_Properties;
        $jci_Properties = True;
    }

    method initFields_Properties() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_Properties_0() {
        self.jinit_Object_0();
        self.initFields_Properties();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3('Start/Tag', self, $!jf_commonStrings.jf_CONSTRUCTOR);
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
        return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_PAGE;
    }
}


JR.register('workflows::template::data::Properties', workflows::template::data::Properties);

