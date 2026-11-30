# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageActionScriptOutputProcessor;

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ImageActionScriptOutputProcessor or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor.jclinit; }

    method jclinit() {
        return if $jci_ImageActionScriptOutputProcessor;
        $jci_ImageActionScriptOutputProcessor = True;
    }

    method initFields_ImageActionScriptOutputProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ImageActionScriptOutputProcessor_0() {
        self.jinit_Object_0();
        self.initFields_ImageActionScriptOutputProcessor();
        self;
    }
    method process_2($imageActionScriptOutputInterface is copy, $frame is copy) {
        $jci_ImageActionScriptOutputProcessor or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.putF_3((JR.s('Start - Processing at: ') ~ JR.s($imageActionScriptOutputInterface.toString_0())), 'ImageActionScriptOutputProcessor', $commonStrings.jf_PROCESS);
        my $imageTypes = $imageActionScriptOutputInterface.getImageTypes_0();
        my $vector = $imageTypes.getVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $imageType = $vector.get_1($index);
            my $imageIOInterface = JR.c('org::allbinary::input::media::image::InputImageIOInterfaceFactory').getInstance_1($imageType);
            $imageIOInterface.save_1($frame);
        }
        }
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor);

