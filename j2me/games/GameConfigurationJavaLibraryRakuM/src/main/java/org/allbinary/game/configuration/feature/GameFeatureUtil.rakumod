# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameFeatureUtil;
my $jsf_GameFeatureUtil__instance = Any;

class org::allbinary::game::configuration::feature::GameFeatureUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_tsUtil is rw = Any;
    has $.jf_enumerationUtil is rw = Any;
    has $.jf_ON_GAME_FEATURE_CHANGE is rw = Any;
    has $.jf_GAME_FEATURE_CHANGED is rw = Any;

    submethod TWEAK() { $jci_GameFeatureUtil or org::allbinary::game::configuration::feature::GameFeatureUtil.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureUtil;
        $jci_GameFeatureUtil = True;
        $jsf_GameFeatureUtil__instance = JR.c('org::allbinary::game::configuration::feature::GameFeatureUtil').new.jinit_GameFeatureUtil_0();
    }
    method jsget_instance() is rw { $jci_GameFeatureUtil or org::allbinary::game::configuration::feature::GameFeatureUtil.jclinit; $jsf_GameFeatureUtil__instance }

    method initFields_GameFeatureUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_enumerationUtil = JR.c('org::allbinary::util::EnumerationUtil').getInstance_0();
        $!jf_ON_GAME_FEATURE_CHANGE = 'onGameFeatureChange';
        $!jf_GAME_FEATURE_CHANGED = 'Game Feature Changed: ';
        self;
    }

    method jinit_GameFeatureUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameFeatureUtil();
        self;
    }
    method getInstance_0() {
        $jci_GameFeatureUtil or org::allbinary::game::configuration::feature::GameFeatureUtil.jclinit;
        return $jsf_GameFeatureUtil__instance;
    }
    method setDefault_1($choiceGroup is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $METHOD_NAME = 'setDefault';
        my $SELECTED_ARRAY_RETURN = 'selectedArray_return[';
        my $SELECTED_SEP = '] = ';
        my $selectedArray_return = JR.newArray($choiceGroup.size_0(), False);
        my $total = $choiceGroup.getSelectedFlags_1($selectedArray_return);
        $stringBuffer.append_1('Multiple Total Choices: ');
        $stringBuffer.appendint_1($total);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $METHOD_NAME);
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $selectedArray_return.elems); JR.inc('INT', $index, 1)) {
            my $isSelected = $selectedArray_return[$index];
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($SELECTED_ARRAY_RETURN);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($SELECTED_SEP);
            $stringBuffer.appendboolean_1($isSelected);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $METHOD_NAME);
            my $selectedChoiceLabel = $choiceGroup.getString_1($index);
            my $gameFeature = JR.c('org::allbinary::game::configuration::feature::Feature').getInstance_1($selectedChoiceLabel);
            if ($features.isDefault_1($gameFeature)) {
                $features.add_1($gameFeature);
                $choiceGroup.setSelectedIndex_2($index, True);
            } else {
                $features.remove_1($gameFeature);
                $choiceGroup.setSelectedIndex_2($index, False);
            }
        }
        }
    }
    method updateMultiple_1($choiceGroup is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $METHOD_NAME = 'updateMultiple';
        my $SELECTED_ARRAY_RETURN = 'selectedArray_return[';
        my $SELECTED_SEP = '] = ';
        my $selectedArray_return = JR.newArray($choiceGroup.size_0(), False);
        my $total = $choiceGroup.getSelectedFlags_1($selectedArray_return);
        $stringBuffer.append_1('Multiple Total Choices: ');
        $stringBuffer.appendint_1($total);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $METHOD_NAME);
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $selectedArray_return.elems); JR.inc('INT', $index, 1)) {
            my $isSelected = $selectedArray_return[$index];
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($SELECTED_ARRAY_RETURN);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($SELECTED_SEP);
            $stringBuffer.appendboolean_1($isSelected);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $METHOD_NAME);
            my $selectedChoiceLabel = $choiceGroup.getString_1($index);
            my $gameFeature = JR.c('org::allbinary::game::configuration::feature::Feature').getInstance_1($selectedChoiceLabel);
            if (((!$isSelected) && $features.isFeature_1($gameFeature))) {
                $features.remove_1($gameFeature);
            } elsif (($isSelected && (!$features.isFeature_1($gameFeature)))) {
                $features.add_1($gameFeature);
            }
        }
        }
    }
    method updateExclusiveForChoiceGroup_1($choiceGroup is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $METHOD_NAME = 'updateExclusive';
        my $SELECTED_ARRAY_RETURN = 'selectedArray_return[';
        my $SELECTED_SEP = '] = ';
        my $selectedArray_return = JR.newArray($choiceGroup.size_0(), False);
        my $total = $choiceGroup.getSelectedFlags_1($selectedArray_return);
        $stringBuffer.append_1('Exclusive Total Choices: 1==');
        $stringBuffer.appendint_1($total);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $METHOD_NAME);
        {
            my $index = 0;
            loop (; ($index < $selectedArray_return.elems); JR.inc('INT', $index, 1)) {
            my $isSelected = $selectedArray_return[$index];
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($SELECTED_ARRAY_RETURN);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($SELECTED_SEP);
            $stringBuffer.appendboolean_1($isSelected);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $METHOD_NAME);
            if ($isSelected) {
                my $selectedChoiceLabel = $choiceGroup.getString_1($index);
                self.updateExclusive_1($selectedChoiceLabel);
            }
        }
        }
    }
    method isExclusive_1($itemLabel is copy) {
        my $enumeration = JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getExclusiveInstance_0().get_0().keys_0();
        my $name = Any;
        while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
            $name = $!jf_enumerationUtil.nextElement_1($enumeration);
            if (($!jf_tsUtil.compareTo_2($itemLabel, $name) == 0)) {
                return True;
            }
        }
        return False;
    }
    method updateExclusive_1($selectedChoiceLabel is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ITEM_LABEL).append_1($selectedChoiceLabel).toString_0(), self, 'updateExclusive');
        my $gameFeature = JR.c('org::allbinary::game::configuration::feature::Feature').getInstance_1($selectedChoiceLabel);
        my $hashtable = JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getExclusiveInstance_0().get_0();
        my $objectArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($hashtable);
        my $basicArrayList = Any;
        my $anyType = Any;
        my $size = $objectArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $anyType = $objectArray[$index];
            $basicArrayList = $hashtable.get_1($anyType);
            self.updateExclusiveList_2($gameFeature, $basicArrayList);
        }
        }
    }
    method updateExclusiveList_2($gameFeature is copy, $list is copy) {
        if ($list.contains_1($gameFeature)) {
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            my $addIndex = $list.indexOf_1($gameFeature);
            my $size = $list.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                if (($addIndex != $index)) {
                    $features.remove_1($list.jf_objectArray[$index]);
                } else {
                    $features.add_1($list.jf_objectArray[$index]);
                }
            }
            }
        }
    }
}


JR.register('org::allbinary::game::configuration::feature::GameFeatureUtil', org::allbinary::game::configuration::feature::GameFeatureUtil);

