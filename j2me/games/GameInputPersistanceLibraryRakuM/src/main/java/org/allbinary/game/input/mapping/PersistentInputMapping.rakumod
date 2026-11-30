# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping
use v6.d;
need JR;
need java::lang::Object;
my $jci_PersistentInputMapping;
my $jsf_PersistentInputMapping__instance = Any;

class org::allbinary::game::input::mapping::PersistentInputMapping is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_enumerationUtil is rw = Any;
    has $.jf_inputMapping is rw = Any;
    has $.jf_inputMappingEventListenerInterface is rw = Any;
    has $.jf_inputPersistance is rw = Any;
    has $.jf_inputMappingEvent is rw = Any;

    submethod TWEAK() { $jci_PersistentInputMapping or org::allbinary::game::input::mapping::PersistentInputMapping.jclinit; }

    method jclinit() {
        return if $jci_PersistentInputMapping;
        $jci_PersistentInputMapping = True;
        $jsf_PersistentInputMapping__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_PersistentInputMapping or org::allbinary::game::input::mapping::PersistentInputMapping.jclinit; $jsf_PersistentInputMapping__instance }

    method initFields_PersistentInputMapping() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_enumerationUtil = JR.c('org::allbinary::util::EnumerationUtil').getInstance_0();
        $!jf_inputMapping = JR.c('org::allbinary::game::input::mapping::InputToGameKeyMapping').new.jinit_InputToGameKeyMapping_0();
        $!jf_inputMappingEventListenerInterface = JR.c('org::allbinary::game::input::mapping::event::NullInputMappingEventListener').jsget_NULL_INPUT_MAPPING_EVENT_LISTENER;
        $!jf_inputMappingEvent = JR.c('org::allbinary::game::input::mapping::event::InputMappingEvent').new.jinit_InputMappingEvent_1(self);
        self;
    }
    method getNullInstance_0() {
        $jci_PersistentInputMapping or org::allbinary::game::input::mapping::PersistentInputMapping.jclinit;
        if ((JR.same($jsf_PersistentInputMapping__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_PersistentInputMapping__instance = JR.c('org::allbinary::game::input::mapping::PersistentInputMapping').new.jinit_PersistentInputMapping_1(JR.c('org::allbinary::game::configuration::persistance::GamePersistanceStrings').getInstance_0().jf_SAVED_INPUT_CONFIGURATION_RECORD_ID);
        }
        return $jsf_PersistentInputMapping__instance;
    }
    method jinit_PersistentInputMapping_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_PersistentInputMapping();
        $!jf_inputPersistance = JR.c('org::allbinary::game::input::InputPersistance').new.jinit_InputPersistance_1($name);
        self;
    }
    method getTotalMapped_0() {
        return self.getInputMapping_0().getHashtable_0().size_0();
    }
    method isDefaultNew_0() {
        return False;
    }
    method getDefault_0() {
        return JR.c('org::allbinary::game::input::mapping::InputToGameKeyMapping').getNullInstance_0();
    }
    method setDefault_1($abeClientInformation is copy) {
        self.getInputMapping_0().removeAll_0();
        self.getInputMapping_0().addMapping_1(self.getDefault_0());
        self.save_1($abeClientInformation);
    }
    method update_1($abeClientInformation is copy) {
        $!jf_inputPersistance.deleteAll_1($abeClientInformation);
        self.save_1($abeClientInformation);
    }
    method save_1($abeClientInformation is copy) {
        $!jf_inputPersistance.save_2($abeClientInformation, self.getInputMapping_0().getHashtable_0());
        $!jf_inputMappingEvent.setInputToGameKeyMapping_1(self.getInputMapping_0());
        if (((self.getInputMappingEventListenerInterface_0()).defined)) {
            self.getInputMappingEventListenerInterface_0().onInputMappingEvent_1($!jf_inputMappingEvent);
        }
    }
    method init_1($abeClientInformation is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_INIT);
        {
            $!jf_inputPersistance.loadAll_1($abeClientInformation);
            CATCH { default {
                my $jcaughtN71532 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71532, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71532;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e);
            $!jf_inputPersistance.deleteRecoreStore_1($abeClientInformation);
            self.setDefault_1($abeClientInformation);
            $!jf_inputPersistance.loadAll_1($abeClientInformation);
                } else {
                    JR.throw($jcaughtN71532);
                }
            } }
        }
        my $list = $!jf_inputPersistance.getList_0();
        my $totalMappedTo = 0;
        my $size = $list.size_0();
        my $hashtable = Any;
        my $enumeration = Any;
        my $mappedToInput = Any;
        my $gameActionInput = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $hashtable = $list.jf_objectArray[$index];
            $enumeration = $hashtable.keys_0();
            while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
                $mappedToInput = $!jf_enumerationUtil.nextElement_1($enumeration);
                $gameActionInput = $hashtable.get_1($mappedToInput);
                JR.inc('INT', $totalMappedTo, 1);
                self.getInputMapping_0().add_2($gameActionInput, $mappedToInput);
            }
        }
        }
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('End - Total Loaded Keys Mapped: ');
        $stringBuffer.appendint_1(self.getTotalMapped_0());
        $stringBuffer.append_1(' to: ');
        $stringBuffer.appendint_1($totalMappedTo);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_INIT);
    }
    method setInputMappingEventListenerInterface_1($inputMappingEventListenerInterface is copy) {
        $!jf_inputMappingEventListenerInterface = $inputMappingEventListenerInterface;
    }
    method getInputMappingEventListenerInterface_0() {
        return $!jf_inputMappingEventListenerInterface;
    }
    method getInputMapping_0() {
        return $!jf_inputMapping;
    }
    method isDelete_1($input is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method isSystemInput_1($input is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
}


JR.register('org::allbinary::game::input::mapping::PersistentInputMapping', org::allbinary::game::input::mapping::PersistentInputMapping);

