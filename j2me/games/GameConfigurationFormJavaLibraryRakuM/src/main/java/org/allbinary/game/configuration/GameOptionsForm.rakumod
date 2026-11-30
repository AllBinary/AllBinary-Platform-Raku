# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::screen::CommandForm;
my $jci_GameOptionsForm;

class org::allbinary::game::configuration::GameOptionsForm is org::allbinary::graphics::displayable::screen::CommandForm {
    has $.jf_meUtil is rw = Any;

    submethod TWEAK() { $jci_GameOptionsForm or org::allbinary::game::configuration::GameOptionsForm.jclinit; }

    method jclinit() {
        return if $jci_GameOptionsForm;
        $jci_GameOptionsForm = True;
        org::allbinary::graphics::displayable::screen::CommandForm.jclinit;
    }

    method initFields_GameOptionsForm() {
        $!jf_meUtil = JR.c('org::allbinary::MIDPUtil').getInstance_0();
        self;
    }
    method jinit_GameOptionsForm_4($commandListener is copy, $title is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CommandForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        self.initFields_GameOptionsForm();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        self.addConfiguration_0();
        my $gameFeatureFormUtil = JR.c('org::allbinary::game::configuration::feature::GameFeatureFormUtil').getInstance_0();
        $gameFeatureFormUtil.addChoiceGroup_3(self, JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getExclusiveInstance_0().get_0(), JR.c('javax::microedition::lcdui::Choice_jstatics').jsget_EXCLUSIVE);
        $gameFeatureFormUtil.addChoiceGroup_3(self, JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getMultipleInstance_0().get_0(), JR.c('javax::microedition::lcdui::Choice_jstatics').jsget_MULTIPLE);
        self.initCommands_1($commandListener);
        self.setItemStateListener_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureItemStateListener').new.jinit_GameFeatureItemStateListener_1(self));
        self.addTextFieldsIfSimulated_0();
        self;
    }
    method closeClientInformation_1($abeClientInformation is copy) {
        self.org::allbinary::graphics::displayable::screen::CommandForm::close_0();
        self.save_1($abeClientInformation);
    }
    method addTextFieldsIfSimulated_0() {
        my $key = JR.c('org::allbinary::input::gyro::OrientationData').getInstance_0().jf_ORIENTATION_SENSOR_INPUT;
        my $hashtable = JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getExclusiveInstance_0().get_0();
        if ((($hashtable).defined)) {
            my $listCanBeNull = $hashtable.get_1($key);
            if ((($listCanBeNull).defined)) {
                my $list = $listCanBeNull;
                if ($list.contains_1(JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').getInstance_0().jf_SIMULATED_ORIENTATION_SENSORS)) {
                    self.addTextFields_0();
                }
            }
        }
    }
    method addTextFields_0() {
        my $hashtable = JR.c('org::allbinary::game::configuration::GameConfigurationTextInput').getHashtable_0();
        my $size = $hashtable.size_0();
        my $objectArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($hashtable);
        my $gameConfigurationTextInput = Any;
        my $textField = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $gameConfigurationTextInput = $hashtable.get_1($objectArray[$index]);
            $textField = JR.c('javax::microedition::lcdui::TextField').new.jinit_TextField_4($gameConfigurationTextInput.getLabel_0(), $gameConfigurationTextInput.getText_0(), 30, JR.c('javax::microedition::lcdui::TextField').jsget_ANY);
            $!jf_meUtil.appendItem_2(self, $textField);
        }
        }
    }
    method addConfiguration_0() {
        my $METHOD_NAME = 'addConfiguration';
        my $NAME = 'Name: ';
        my $list = JR.c('org::allbinary::game::configuration::GameConfigurationSingleton').getInstance_0().getOptionsBasicArrayList_0();
        my $GAUGE_CHANGE = JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0().jf_GAUGE_CHANGE;
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $list.size_0();
        my $gameConfiguration = Any;
        my $gauge = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $gameConfiguration = $list.jf_objectArray[$index];
            $stringMaker.delete_2(0, $stringMaker.length_0());
            self.jf_logUtil.putF_3($stringMaker.append_1($NAME).append_1($gameConfiguration.toString_0()).toString_0(), self, $METHOD_NAME);
            $gauge = JR.c('org::allbinary::game::configuration::GameConfigurationGauge').new.jinit_GameConfigurationGauge_1($gameConfiguration);
            $gauge.setDefaultCommand_1($GAUGE_CHANGE);
            $gauge.setItemCommandListener_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureItemCommandListener').new.jinit_GameFeatureItemCommandListener_1(self));
            $!jf_meUtil.appendItem_2(self, $gauge);
        }
        }
    }
    method initCommands_1($cmdListener is copy) {
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        self.removeAllCommands_0();
        self.addCommand_1($gameCommandsFactory.jf_CLOSE_OPTIONS);
        self.addCommand_1($gameCommandsFactory.jf_DEFAULT_OPTIONS);
        self.setCommandListener_1($cmdListener);
    }
    method save_1($abeClientInformation is copy) {
        my $size = self.size_0();
        my $item = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $item = self.get_1($index);
            if (JR.instanceOf($item, JR.c('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                JR.c('org::allbinary::game::configuration::GameConfigurationUtil').getInstance_0().update_1($item);
            } elsif (JR.instanceOf($item, JR.c('javax::microedition::lcdui::TextField'))) {
                JR.c('org::allbinary::game::configuration::GameConfigurationTextInput').update_1($item);
            }
        }
        }
        JR.c('org::allbinary::game::configuration::GameConfigurationUtil').getInstance_0().updateCompetitionValue_0();
        my $hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        my $SCALE = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().jf_SCALE;
        $hashtable.put_2($SCALE.getName_0(), JR.c('java::lang::Integer').toString_1($SCALE.getValue_0().intValue_0()));
        my $keyValuePersistance = JR.c('org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton').getInstance_0();
        $keyValuePersistance.clear_0();
        $keyValuePersistance.loadAll_1($abeClientInformation);
        my $list = $keyValuePersistance.getIds_0();
        $keyValuePersistance.save_2($abeClientInformation, $hashtable);
        my $size2 = $list.size_0();
        my $integer = Any;
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            $integer = $list.jf_objectArray[$index];
            $keyValuePersistance.delete_2($abeClientInformation, $integer.intValue_0());
        }
        }
    }
}


JR.register('org::allbinary::game::configuration::GameOptionsForm', org::allbinary::game::configuration::GameOptionsForm);

