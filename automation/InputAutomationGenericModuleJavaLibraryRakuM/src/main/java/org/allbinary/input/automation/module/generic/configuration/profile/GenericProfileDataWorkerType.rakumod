# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerTypeInterface;
my $jci_GenericProfileDataWorkerType;
my $jsf_GenericProfileDataWorkerType__hashMap = Any;
my $jsf_GenericProfileDataWorkerType__SAVED_CAPTURE = Any;
my $jsf_GenericProfileDataWorkerType__SCREEN_CAPTURE = Any;
my $jsf_GenericProfileDataWorkerType__COMPARISON = Any;
my $jsf_GenericProfileDataWorkerType__MOTION = Any;

class org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType is java::lang::Object does org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerTypeInterface {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_GenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileDataWorkerType;
        $jci_GenericProfileDataWorkerType = True;
        $jsf_GenericProfileDataWorkerType__hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $jsf_GenericProfileDataWorkerType__SAVED_CAPTURE = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType').jsget_SAVED_CAPTURE;
        $jsf_GenericProfileDataWorkerType__SCREEN_CAPTURE = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').new.jinit_GenericProfileDataWorkerType_1((JR.s('Screen ') ~ JR.s(JR.c('org::allbinary::input::media::image::InputImageType').jsget_CAPTURE.getName_0())));
        $jsf_GenericProfileDataWorkerType__COMPARISON = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').new.jinit_GenericProfileDataWorkerType_1(JR.c('org::allbinary::input::media::image::InputImageType').jsget_COMPARISON.getName_0());
        $jsf_GenericProfileDataWorkerType__MOTION = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').new.jinit_GenericProfileDataWorkerType_1(JR.c('org::allbinary::input::media::image::InputImageType').jsget_MOTION.getName_0());
    }
    method jsget_hashMap() is rw { $jci_GenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType.jclinit; $jsf_GenericProfileDataWorkerType__hashMap }
    method jsget_SAVED_CAPTURE() is rw { $jci_GenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType.jclinit; $jsf_GenericProfileDataWorkerType__SAVED_CAPTURE }
    method jsget_SCREEN_CAPTURE() is rw { $jci_GenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType.jclinit; $jsf_GenericProfileDataWorkerType__SCREEN_CAPTURE }
    method jsget_COMPARISON() is rw { $jci_GenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType.jclinit; $jsf_GenericProfileDataWorkerType__COMPARISON }
    method jsget_MOTION() is rw { $jci_GenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType.jclinit; $jsf_GenericProfileDataWorkerType__MOTION }

    method initFields_GenericProfileDataWorkerType() {
        self;
    }
    method jinit_GenericProfileDataWorkerType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_GenericProfileDataWorkerType();
        self.setName_1($name);
        $jsf_GenericProfileDataWorkerType__hashMap.put_2(self.getName_0(), self);
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData').jsget_NAME, $!jf_name);
        return $node;
    }
    method toString_0() {
        return (JR.s('GenericProfileDataWorkerType: ') ~ JR.s(self.getName_0()));
    }
    method getInstance_1($node is copy) {
        $jci_GenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType.jclinit;
        my $name = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node);
        return $jsf_GenericProfileDataWorkerType__hashMap.get_1($name);
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType);

