# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud
use v6.d;
need JR;
need java::lang::Object;
my $jci_LapInfo;
my $jsf_LapInfo__NULL_LAP_INFO = Any;

class org::allbinary::game::layer::hud::LapInfo is java::lang::Object {
    has $.jf_numberOfLaps is rw = 0;
    has $.jf_totalLaps is rw = 0;

    submethod TWEAK() { $jci_LapInfo or org::allbinary::game::layer::hud::LapInfo.jclinit; }

    method jclinit() {
        return if $jci_LapInfo;
        $jci_LapInfo = True;
        $jsf_LapInfo__NULL_LAP_INFO = JR.c('org::allbinary::game::layer::hud::LapInfo').new.jinit_LapInfo_1(JR.i32(-1));
    }
    method jsget_NULL_LAP_INFO() is rw { $jci_LapInfo or org::allbinary::game::layer::hud::LapInfo.jclinit; $jsf_LapInfo__NULL_LAP_INFO }

    method initFields_LapInfo() {
        self;
    }
    method jinit_LapInfo_1($totalLaps is copy) {
        self.jinit_Object_0();
        self.initFields_LapInfo();
        $!jf_totalLaps = $totalLaps;
        $!jf_numberOfLaps = 1;
        self;
    }
    method add_0() {
        JR.inc('INT', $!jf_numberOfLaps, 1);
    }
    method getCurrentLap_0() {
        return $!jf_numberOfLaps;
    }
    method getTotalLaps_0() {
        return $!jf_totalLaps;
    }
    method isDone_0() {
        if (($!jf_numberOfLaps >= $!jf_totalLaps)) {
            return True;
        }
        return False;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('isDone: ');
        $stringBuffer.appendboolean_1(self.isDone_0());
        $stringBuffer.append_1(' CurrentLap: ');
        $stringBuffer.appendint_1(self.getCurrentLap_0());
        $stringBuffer.append_1(' Total Laps: ');
        $stringBuffer.appendint_1(self.getTotalLaps_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::layer::hud::LapInfo', org::allbinary::game::layer::hud::LapInfo);

