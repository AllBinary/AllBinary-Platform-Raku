# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_InGameFeatureChoiceGroups;
my $jsf_InGameFeatureChoiceGroups__gameFeatureChoiceGroupsExclusive = Any;
my $jsf_InGameFeatureChoiceGroups__gameFeatureChoiceGroupsMultiple = Any;

class org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups is java::lang::Object {
    has $.jf_hashtable is rw = Any;

    submethod TWEAK() { $jci_InGameFeatureChoiceGroups or org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups.jclinit; }

    method jclinit() {
        return if $jci_InGameFeatureChoiceGroups;
        $jci_InGameFeatureChoiceGroups = True;
        $jsf_InGameFeatureChoiceGroups__gameFeatureChoiceGroupsExclusive = JR.c('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups').new.jinit_InGameFeatureChoiceGroups_0();
        $jsf_InGameFeatureChoiceGroups__gameFeatureChoiceGroupsMultiple = JR.c('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups').new.jinit_InGameFeatureChoiceGroups_0();
    }
    method jsget_gameFeatureChoiceGroupsExclusive() is rw { $jci_InGameFeatureChoiceGroups or org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups.jclinit; $jsf_InGameFeatureChoiceGroups__gameFeatureChoiceGroupsExclusive }
    method jsget_gameFeatureChoiceGroupsMultiple() is rw { $jci_InGameFeatureChoiceGroups or org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups.jclinit; $jsf_InGameFeatureChoiceGroups__gameFeatureChoiceGroupsMultiple }

    method initFields_InGameFeatureChoiceGroups() {
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }
    method jinit_InGameFeatureChoiceGroups_0() {
        self.jinit_Object_0();
        self.initFields_InGameFeatureChoiceGroups();
        self;
    }
    method getExclusiveInstance_0() {
        $jci_InGameFeatureChoiceGroups or org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups.jclinit;
        return $jsf_InGameFeatureChoiceGroups__gameFeatureChoiceGroupsExclusive;
    }
    method getMultipleInstance_0() {
        $jci_InGameFeatureChoiceGroups or org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups.jclinit;
        return $jsf_InGameFeatureChoiceGroups__gameFeatureChoiceGroupsMultiple;
    }
    method get_0() {
        return $!jf_hashtable;
    }
    method add_2($name is copy, $list is copy) {
        $!jf_hashtable.put_2($name, $list);
    }
}


JR.register('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups', org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups);

