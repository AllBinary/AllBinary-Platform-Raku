# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameFeatureFormUtil;
my $jsf_GameFeatureFormUtil__instance = Any;

class org::allbinary::game::configuration::feature::GameFeatureFormUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_meUtil is rw = Any;

    submethod TWEAK() { $jci_GameFeatureFormUtil or org::allbinary::game::configuration::feature::GameFeatureFormUtil.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureFormUtil;
        $jci_GameFeatureFormUtil = True;
        $jsf_GameFeatureFormUtil__instance = JR.c('org::allbinary::game::configuration::feature::GameFeatureFormUtil').new.jinit_GameFeatureFormUtil_0();
    }
    method jsget_instance() is rw { $jci_GameFeatureFormUtil or org::allbinary::game::configuration::feature::GameFeatureFormUtil.jclinit; $jsf_GameFeatureFormUtil__instance }

    method initFields_GameFeatureFormUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_meUtil = JR.c('org::allbinary::MIDPUtil').getInstance_0();
        self;
    }

    method jinit_GameFeatureFormUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameFeatureFormUtil();
        self;
    }
    method getInstance_0() {
        $jci_GameFeatureFormUtil or org::allbinary::game::configuration::feature::GameFeatureFormUtil.jclinit;
        return $jsf_GameFeatureFormUtil__instance;
    }
    method getChoiceGroup_3($hashtable is copy, $name is copy, $option is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $choiceGroup = JR.c('javax::microedition::lcdui::ChoiceGroup').new.jinit_ChoiceGroup_4($name, $option, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0(), JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE_ARRAY);
        my $list = $hashtable.get_1($name);
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $ADD_CHOICE = ': Adding Choice: ';
        my $GET_CHOICE_GROUP = 'getChoiceGroup';
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $gameFeature = $list.jf_objectArray[$index];
            $stringMaker.delete_2(0, $stringMaker.length_0());
            $!jf_logUtil.putF_3($stringMaker.append_1($name).append_1($ADD_CHOICE).append_1($gameFeature.toString_0()).toString_0(), self, $GET_CHOICE_GROUP);
            $choiceGroup.append_2($gameFeature.toString_0(), JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE);
            if ($features.isFeature_1($gameFeature)) {
                $choiceGroup.setSelectedIndex_2($index, True);
            }
        }
        }
        return $choiceGroup;
    }
    method addChoiceGroup_3($form is copy, $hashtable is copy, $option is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $ADDING_CHOICE_GROUP = 'Adding Choice Group: ';
        my $ADD_CHOICE_GROUP = 'addChoiceGroup';
        my $size = $hashtable.size_0();
        my $objectArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($hashtable);
        my $name = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $name = $objectArray[$index];
            $stringMaker.delete_2(0, $stringMaker.length_0());
            $!jf_logUtil.putF_3($stringMaker.append_1($ADDING_CHOICE_GROUP).append_1($name).toString_0(), self, $ADD_CHOICE_GROUP);
            $!jf_meUtil.appendItem_2($form, self.getChoiceGroup_3($hashtable, $name, $option));
        }
        }
    }
    method setDefault_1($form is copy) {
        my $size = $form.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $form.get_1($index);
            if (JR.instanceOf($item, JR.c('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                JR.c('org::allbinary::game::configuration::GameConfigurationUtil').getInstance_0().setDefault_1($item);
            } elsif (JR.instanceOf($item, JR.c('javax::microedition::lcdui::ChoiceGroup'))) {
                JR.c('org::allbinary::game::configuration::feature::GameFeatureUtil').getInstance_0().setDefault_1($item);
            }
        }
        }
    }
}


JR.register('org::allbinary::game::configuration::feature::GameFeatureFormUtil', org::allbinary::game::configuration::feature::GameFeatureFormUtil);

