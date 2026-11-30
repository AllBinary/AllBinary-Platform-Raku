# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameFeatureChoiceGroups;
my $jsf_GameFeatureChoiceGroups__gameFeatureChoiceGroupsExclusive = Any;
my $jsf_GameFeatureChoiceGroups__gameFeatureChoiceGroupsMultiple = Any;

class org::allbinary::game::configuration::feature::GameFeatureChoiceGroups is java::lang::Object {
    has $.jf_hashtable is rw = Any;

    submethod TWEAK() { $jci_GameFeatureChoiceGroups or org::allbinary::game::configuration::feature::GameFeatureChoiceGroups.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureChoiceGroups;
        $jci_GameFeatureChoiceGroups = True;
        $jsf_GameFeatureChoiceGroups__gameFeatureChoiceGroupsExclusive = JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').new.jinit_GameFeatureChoiceGroups_0();
        $jsf_GameFeatureChoiceGroups__gameFeatureChoiceGroupsMultiple = JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').new.jinit_GameFeatureChoiceGroups_0();
    }
    method jsget_gameFeatureChoiceGroupsExclusive() is rw { $jci_GameFeatureChoiceGroups or org::allbinary::game::configuration::feature::GameFeatureChoiceGroups.jclinit; $jsf_GameFeatureChoiceGroups__gameFeatureChoiceGroupsExclusive }
    method jsget_gameFeatureChoiceGroupsMultiple() is rw { $jci_GameFeatureChoiceGroups or org::allbinary::game::configuration::feature::GameFeatureChoiceGroups.jclinit; $jsf_GameFeatureChoiceGroups__gameFeatureChoiceGroupsMultiple }

    method initFields_GameFeatureChoiceGroups() {
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }
    method jinit_GameFeatureChoiceGroups_0() {
        self.jinit_Object_0();
        self.initFields_GameFeatureChoiceGroups();
        self;
    }
    method getExclusiveInstance_0() {
        $jci_GameFeatureChoiceGroups or org::allbinary::game::configuration::feature::GameFeatureChoiceGroups.jclinit;
        return $jsf_GameFeatureChoiceGroups__gameFeatureChoiceGroupsExclusive;
    }
    method getMultipleInstance_0() {
        $jci_GameFeatureChoiceGroups or org::allbinary::game::configuration::feature::GameFeatureChoiceGroups.jclinit;
        return $jsf_GameFeatureChoiceGroups__gameFeatureChoiceGroupsMultiple;
    }
    method get_0() {
        return $!jf_hashtable;
    }
    method add_2($name is copy, $list is copy) {
        $!jf_hashtable.put_2($name, $list);
    }
}


JR.register('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups', org::allbinary::game::configuration::feature::GameFeatureChoiceGroups);

