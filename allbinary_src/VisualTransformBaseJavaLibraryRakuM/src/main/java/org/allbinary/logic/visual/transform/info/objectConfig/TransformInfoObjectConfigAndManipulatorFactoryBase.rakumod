# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryInterface;
my $jci_TransformInfoObjectConfigAndManipulatorFactoryBase;

class org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase is java::lang::Object does org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectConfigAndManipulatorFactoryBase or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectConfigAndManipulatorFactoryBase;
        $jci_TransformInfoObjectConfigAndManipulatorFactoryBase = True;
    }

    method initFields_TransformInfoObjectConfigAndManipulatorFactoryBase() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectConfigAndManipulatorFactoryBase();
        self;
    }
    multi method getInstance_3($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $objectConfigFileAbPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getInstance_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    multi method getInstance_3($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase', org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase);

