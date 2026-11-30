# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameConfiguration;
my $jsf_GameConfiguration__MIN_VALUE = Any;

class org::allbinary::game::configuration::GameConfiguration is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_defaultValue is rw = Any;
    has $.jf_value is rw = Any;
    has $.jf_minValue is rw = Any;
    has $.jf_maxValue is rw = Any;
    has $.jf_modifiable is rw = Any;

    submethod TWEAK() { $jci_GameConfiguration or org::allbinary::game::configuration::GameConfiguration.jclinit; }

    method jclinit() {
        return if $jci_GameConfiguration;
        $jci_GameConfiguration = True;
        $jsf_GameConfiguration__MIN_VALUE = JR.c('java::lang::Integer').jsget_MIN_VALUE;
    }
    method jsget_MIN_VALUE() is rw { $jci_GameConfiguration or org::allbinary::game::configuration::GameConfiguration.jclinit; $jsf_GameConfiguration__MIN_VALUE }

    method initFields_GameConfiguration() {
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_defaultValue = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0);
        $!jf_value = JR.c('org::allbinary::game::configuration::GameConfiguration').jsget_MIN_VALUE;
        $!jf_minValue = $!jf_defaultValue;
        $!jf_maxValue = $!jf_defaultValue;
        $!jf_modifiable = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
        self;
    }
    method jinit_GameConfiguration_4($name is copy, $defaultValue is copy, $minValue is copy, $maxValue is copy) {
        self.jinit_Object_0();
        self.initFields_GameConfiguration();
        self.setName_1($name);
        self.setDefaultValue_1($defaultValue);
        $!jf_value = self.getDefaultValue_0();
        self.setMinValue_1($minValue);
        self.setMaxValue_1($maxValue);
        JR.c('org::allbinary::game::configuration::GameConfigurationSingleton').getInstance_0().getHashtable_0().put_2(self.getName_0(), self);
        self;
    }
    method setValue_1($value is copy) {
        if ((!JR.same($!jf_value, $value))) {
            my $oldValue = $!jf_value;
            $!jf_value = $value;
            JR.c('org::allbinary::game::configuration::event::GameFeatureEventHandler').getInstance_0().fireEvent_1(JR.c('org::allbinary::game::configuration::event::GameFeatureEvent').new.jinit_GameFeatureEvent_2(self, JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_name).append_1(' value: from: ').appendint_1($oldValue.intValue_0()).append_1(' to ').appendint_1($!jf_value.intValue_0()).toString_0()));
        }
    }
    method getValue_0() {
        return $!jf_value;
    }
    method setMaxValue_1($maxValue is copy) {
        $!jf_maxValue = $maxValue;
    }
    method getMaxValue_0() {
        return $!jf_maxValue;
    }
    method setMinValue_1($minValue is copy) {
        $!jf_minValue = $minValue;
    }
    method getMinValue_0() {
        return $!jf_minValue;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setDefaultValue_1($defaultValue is copy) {
        $!jf_defaultValue = $defaultValue;
    }
    method getDefaultValue_0() {
        return $!jf_defaultValue;
    }
    method setDefault_0() {
        self.setValue_1(self.getDefaultValue_0());
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Name: ');
        $stringBuffer.append_1($!jf_name);
        $stringBuffer.append_1(' Min: ');
        $stringBuffer.appendint_1(self.getMinValue_0().intValue_0());
        $stringBuffer.append_1(' Max: ');
        $stringBuffer.appendint_1(self.getMaxValue_0().intValue_0());
        $stringBuffer.append_1(' Value: ');
        $stringBuffer.appendint_1(self.getValue_0().intValue_0());
        $stringBuffer.append_1(' Default: ');
        $stringBuffer.appendint_1(self.getDefaultValue_0().intValue_0());
        $stringBuffer.append_1(' Modifiable: ');
        $stringBuffer.appendboolean_1(self.isModifiable_0().booleanValue_0());
        return $stringBuffer.toString_0();
    }
    method setModifiable_1($modifiable is copy) {
        $!jf_modifiable = $modifiable;
    }
    method isModifiable_0() {
        return $!jf_modifiable;
    }
}


JR.register('org::allbinary::game::configuration::GameConfiguration', org::allbinary::game::configuration::GameConfiguration);

