# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryMediaManagerShutdown;
my $jsf_AllBinaryMediaManagerShutdown__instance = Any;

class org::allbinary::media::audio::AllBinaryMediaManagerShutdown is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryMediaManagerShutdown or org::allbinary::media::audio::AllBinaryMediaManagerShutdown.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryMediaManagerShutdown;
        $jci_AllBinaryMediaManagerShutdown = True;
        $jsf_AllBinaryMediaManagerShutdown__instance = JR.c('org::allbinary::media::audio::AllBinaryMediaManagerShutdown').new.jinit_AllBinaryMediaManagerShutdown_0();
    }
    method jsget_instance() is rw { $jci_AllBinaryMediaManagerShutdown or org::allbinary::media::audio::AllBinaryMediaManagerShutdown.jclinit; $jsf_AllBinaryMediaManagerShutdown__instance }

    method initFields_AllBinaryMediaManagerShutdown() {
        self;
    }

    method jinit_AllBinaryMediaManagerShutdown_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryMediaManagerShutdown();
        self;
    }
    method shutdown_1($soundsFactoryInterface is copy) {
        $jci_AllBinaryMediaManagerShutdown or org::allbinary::media::audio::AllBinaryMediaManagerShutdown.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.putF_3($commonStrings.jf_START, $jsf_AllBinaryMediaManagerShutdown__instance, 'shutdown');
        JR.c('org::allbinary::media::audio::AllBinaryMediaManager').shutdown_1($soundsFactoryInterface);
    }
}


JR.register('org::allbinary::media::audio::AllBinaryMediaManagerShutdown', org::allbinary::media::audio::AllBinaryMediaManagerShutdown);

