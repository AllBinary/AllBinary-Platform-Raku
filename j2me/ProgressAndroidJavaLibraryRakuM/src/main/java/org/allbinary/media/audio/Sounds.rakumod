# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_Sounds;

class org::allbinary::media::audio::Sounds is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_soundStrings is rw = Any;
    has $.jf_soundsFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_Sounds or org::allbinary::media::audio::Sounds.jclinit; }

    method jclinit() {
        return if $jci_Sounds;
        $jci_Sounds = True;
    }

    method initFields_Sounds() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_soundStrings = JR.c('org::allbinary::media::audio::SoundStrings').getInstance_0();
        self;
    }
    method jinit_Sounds_1($soundsFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_Sounds();
        $!jf_soundsFactoryInterface = $soundsFactoryInterface;
        self;
    }
    method init_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_INIT);
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $!jf_soundsFactoryInterface.init_0();
        my $soundInterfaceArray = $!jf_soundsFactoryInterface.getSoundInterfaceArray_0();
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $indexInteger = Any;
        my $indexString = Any;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $i = 0;
            loop (; ($i < $soundInterfaceArray.elems); JR.inc('INT', $i, 1)) {
            my $soundInterfaceCanBeNull = $soundInterfaceArray[$i];
            if ((($soundInterfaceCanBeNull).defined)) {
                $indexInteger = $smallIntegerSingletonFactory.getAt_1($i);
                $indexString = $indexInteger.toString_0();
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1($commonLabels.jf_INDEX_LABEL);
                $stringBuffer.append_1($indexString);
                $stringBuffer.append_1($!jf_soundStrings.jf_SOUND);
                $stringBuffer.append_1(JR.getClass($soundInterfaceCanBeNull).getName_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_INIT);
                $soundInterfaceCanBeNull.init_0();
                $progressCanvas.addNormalPortion_2(100, JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_soundStrings.jf_INIT_SOUND).append_1($indexString).toString_0());
            }
        }
        }
        $!jf_soundsFactoryInterface.setInitialized_1(True);
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_INIT);
    }
    method stopAll_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_soundStrings.jf_STOP_ALL);
        my $soundInterfaceArray = $!jf_soundsFactoryInterface.getSoundInterfaceArray_0();
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        my $player = Any;
        {
            my $index = 0;
            loop (; ($index < $soundInterfaceArray.elems); JR.inc('INT', $index, 1)) {
            if ((($soundInterfaceArray[$index]).defined)) {
                $player = $soundInterfaceArray[$index].getPlayerP_0();
                if ((($player).defined)) {
                    $player.stop_0();
                    $progressCanvas.addPortion_3(100, $!jf_soundStrings.jf_STOPPING_SOUND, $index);
                }
            }
        }
        }
    }
    method closeAll_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_soundStrings.jf_CLOSE_ALL);
        my $soundInterfaceArray = $!jf_soundsFactoryInterface.getSoundInterfaceArray_0();
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        my $player = Any;
        {
            my $index = 0;
            loop (; ($index < $soundInterfaceArray.elems); JR.inc('INT', $index, 1)) {
            if ((($soundInterfaceArray[$index]).defined)) {
                $player = $soundInterfaceArray[$index].getPlayerP_0();
                if ((($player).defined)) {
                    $player.close_0();
                    $progressCanvas.addPortion_3(100, $!jf_soundStrings.jf_CLOSING_SOUND, $index);
                }
            }
        }
        }
    }
}


JR.register('org::allbinary::media::audio::Sounds', org::allbinary::media::audio::Sounds);

