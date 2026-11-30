# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_Feature;
my $jsf_Feature__hashtable = Any;

class org::allbinary::game::configuration::feature::Feature is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_Feature or org::allbinary::game::configuration::feature::Feature.jclinit; }

    method jclinit() {
        return if $jci_Feature;
        $jci_Feature = True;
        $jsf_Feature__hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
    }
    method jsget_hashtable() is rw { $jci_Feature or org::allbinary::game::configuration::feature::Feature.jclinit; $jsf_Feature__hashtable }

    method initFields_Feature() {
        self;
    }
    method jinit_Feature_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_Feature();
        $!jf_name = $name;
        JR.c('org::allbinary::game::configuration::feature::Feature').add_2($name, self);
        JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().add_1(self);
        self;
    }
    method getInstance_1($name is copy) {
        $jci_Feature or org::allbinary::game::configuration::feature::Feature.jclinit;
        return $jsf_Feature__hashtable.get_1($name);
    }
    method add_2($name is copy, $gameFeature is copy) {
        $jci_Feature or org::allbinary::game::configuration::feature::Feature.jclinit;
        $jsf_Feature__hashtable.put_2($name, $gameFeature);
    }
    method toString_0() {
        return self.getName_0();
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::configuration::feature::Feature', org::allbinary::game::configuration::feature::Feature);

