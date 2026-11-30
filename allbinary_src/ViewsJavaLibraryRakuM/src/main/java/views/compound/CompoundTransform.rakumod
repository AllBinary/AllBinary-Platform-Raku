# Generated Code Do Not Modify
# package views.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::AbTransformer;
my $jci_CompoundTransform;

class views::compound::CompoundTransform is org::allbinary::logic::visual::transform::AbTransformer {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;

    submethod TWEAK() { $jci_CompoundTransform or views::compound::CompoundTransform.jclinit; }

    method jclinit() {
        return if $jci_CompoundTransform;
        $jci_CompoundTransform = True;
        org::allbinary::logic::visual::transform::AbTransformer.jclinit;
    }

    method initFields_CompoundTransform() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_CompoundTransform_1($transformInfoInterface is copy) {
        self.jinit_AbTransformer_1($transformInfoInterface);
        self.initFields_CompoundTransform();
        self.setURIResolver_1(JR.c('org::allbinary::data::tree::dom::StoreUriResolver').new.jinit_StoreUriResolver_2(self.getTransformInfoInterface_0(), self.getURIResolver_0()));
        my $objectConfig = JR.c('views::compound::objectConfig::CompoundContextTransformInfoObjectConfig').new.jinit_CompoundContextTransformInfoObjectConfig_3($!jf_abeClientInformation, self.getTransformInfoInterface_0(), self.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0());
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s("\nObjectConfig: \n") ~ JR.s($objectConfig.toString_0())), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        my $templateInputStream = $objectConfig.createInputStream_0();
        self.setInputStream_1($templateInputStream);
        self;
    }
}


JR.register('views::compound::CompoundTransform', views::compound::CompoundTransform);

