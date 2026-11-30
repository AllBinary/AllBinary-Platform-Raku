# Generated Code Do Not Modify
# package tags.generic
use v6.d;
need JR;
need java::lang::Object;
need tags::TransformTag;
my $jci_GenericViewTag;

class tags::generic::GenericViewTag is tags::TransformTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_output is rw = Any;
    has $.jf_file is rw = Any;

    submethod TWEAK() { $jci_GenericViewTag or tags::generic::GenericViewTag.jclinit; }

    method jclinit() {
        return if $jci_GenericViewTag;
        $jci_GenericViewTag = True;
        tags::TransformTag.jclinit;
    }

    method initFields_GenericViewTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GenericViewTag_0() {
        self.jinit_TransformTag_0();
        self.initFields_GenericViewTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method setOutput_1($value is copy) {
        $!jf_output = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_NAME, $!jf_output);
    }
    method setFile_1($value is copy) {
        $!jf_file = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_FILE, $!jf_file);
    }
}


JR.register('tags::generic::GenericViewTag', tags::generic::GenericViewTag);

