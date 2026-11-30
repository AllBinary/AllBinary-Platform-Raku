# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_LocalPlayerInputIdFactory;
my $jsf_LocalPlayerInputIdFactory__instance = Any;

class org::allbinary::game::input::LocalPlayerInputIdFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_MAX_NUMBER_OF_PLAYERS is rw = 0;
    has $.jf_MAX_FAST_DEVICEID is rw = 0;
    has $.jf_deviceIdToplayerId is rw = Any;
    has $.jf_playerIdToDeviceId is rw = Any;
    has $.jf_playersInPlay is rw = Any;
    has $.jf_totalDevicesMapped is rw = 0;

    submethod TWEAK() { $jci_LocalPlayerInputIdFactory or org::allbinary::game::input::LocalPlayerInputIdFactory.jclinit; }

    method jclinit() {
        return if $jci_LocalPlayerInputIdFactory;
        $jci_LocalPlayerInputIdFactory = True;
        $jsf_LocalPlayerInputIdFactory__instance = JR.c('org::allbinary::game::input::LocalPlayerInputIdFactory').new.jinit_LocalPlayerInputIdFactory_0();
    }
    method jsget_instance() is rw { $jci_LocalPlayerInputIdFactory or org::allbinary::game::input::LocalPlayerInputIdFactory.jclinit; $jsf_LocalPlayerInputIdFactory__instance }

    method initFields_LocalPlayerInputIdFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_MAX_NUMBER_OF_PLAYERS = 6;
        $!jf_MAX_FAST_DEVICEID = 65;
        $!jf_deviceIdToplayerId = JR.newArray($!jf_MAX_FAST_DEVICEID, 0);
        $!jf_playerIdToDeviceId = JR.newArray($!jf_MAX_NUMBER_OF_PLAYERS, 0);
        $!jf_playersInPlay = JR.newArray($!jf_MAX_NUMBER_OF_PLAYERS, False);
        $!jf_totalDevicesMapped = 0;
        self;
    }
    method jinit_LocalPlayerInputIdFactory_0() {
        self.jinit_Object_0();
        self.initFields_LocalPlayerInputIdFactory();
        {
            my $index = JR.i32($!jf_deviceIdToplayerId.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_deviceIdToplayerId[$index] = JR.i32(-1);
        }
        }
        self;
    }
    method getInstance_0() {
        $jci_LocalPlayerInputIdFactory or org::allbinary::game::input::LocalPlayerInputIdFactory.jclinit;
        return $jsf_LocalPlayerInputIdFactory__instance;
    }
    method getDeviceId_1($playerInputId is copy) {
        return $!jf_playerIdToDeviceId[$playerInputId];
    }
    method getPlayerForDevice_1($deviceId is copy) {
        my $index = 0;
        if (($deviceId < $!jf_MAX_FAST_DEVICEID)) {
            my $playerInputId = $!jf_deviceIdToplayerId[$deviceId];
            if (($playerInputId != JR.i32(-1))) {
                return $playerInputId;
            }
        } else {
            {
                $index = JR.i32($!jf_totalDevicesMapped - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                if (($!jf_playerIdToDeviceId[$index] == $deviceId)) {
                    return $index;
                }
            }
            }
        }
        $index = $!jf_totalDevicesMapped;
        if (($deviceId < $!jf_MAX_FAST_DEVICEID)) {
            $!jf_deviceIdToplayerId[$deviceId] = $index;
        } else {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Added DeviceId: ').appendint_1($deviceId).append_1(' beyond fast Id list').toString_0(), self, 'getPlayerForDevice');
        }
        $!jf_playerIdToDeviceId[$index] = $deviceId;
        JR.c('org::allbinary::game::input::analog::AnalogLocationInputFactory').getInstance_0().addPlayer_1($!jf_totalDevicesMapped);
        JR.inc('INT', $!jf_totalDevicesMapped, 1);
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Added DeviceId: ').appendint_1($deviceId).append_1(' at: ').appendint_1($index).append_1(' Total: ').appendint_1($!jf_totalDevicesMapped).toString_0(), self, 'getPlayerForDevice');
        return $index;
    }
    method getTotalDevicesInPlay_0() {
        my $total = 0;
        {
            my $index = JR.i32($!jf_totalDevicesMapped - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if (($!jf_playersInPlay[$index] == True)) {
                JR.inc('INT', $total, 1);
            }
        }
        }
        return $total;
    }
    method isPlayerInPlay_1($playerInputId is copy) {
        return $!jf_playersInPlay[$playerInputId];
    }
    method setPlayerInPlay_1($playerInputId is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Setting PlayerInPlay with playerInputId: ').appendint_1($playerInputId).toString_0(), self, 'setPlayerInPlay');
        $!jf_playersInPlay[$playerInputId] = True;
    }
    method setPlayerOutOfPlay_1($playerInputId is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Setting PlayerOutOfPlay with playerInputId: ').appendint_1($playerInputId).toString_0(), self, 'setPlayerOutOfPlay');
        $!jf_playersInPlay[$playerInputId] = False;
    }
    method getPlayersInPlay_0() {
        return $!jf_playersInPlay;
    }
}


JR.register('org::allbinary::game::input::LocalPlayerInputIdFactory', org::allbinary::game::input::LocalPlayerInputIdFactory);

