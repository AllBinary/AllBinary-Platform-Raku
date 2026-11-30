# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputFeatureFactory;
my $jsf_InputFeatureFactory__instance = Any;

class org::allbinary::game::configuration::feature::InputFeatureFactory is java::lang::Object {
    has $.jf_REMOVE_DUPLICATE_KEY_PRESSES is rw = Any;
    has $.jf_INPUT_MAPPING is rw = Any;
    has $.jf_MULTI_KEY_PRESS is rw = Any;
    has $.jf_SINGLE_KEY_REPEAT_PRESS is rw = Any;
    has $.jf_SINGLE_KEY_PRESS is rw = Any;

    submethod TWEAK() { $jci_InputFeatureFactory or org::allbinary::game::configuration::feature::InputFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_InputFeatureFactory;
        $jci_InputFeatureFactory = True;
        $jsf_InputFeatureFactory__instance = JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').new.jinit_InputFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_InputFeatureFactory or org::allbinary::game::configuration::feature::InputFeatureFactory.jclinit; $jsf_InputFeatureFactory__instance }

    method initFields_InputFeatureFactory() {
        $!jf_REMOVE_DUPLICATE_KEY_PRESSES = JR.c('org::allbinary::game::configuration::feature::InputFeature').new.jinit_InputFeature_1('Remove Duplicate Key Presses');
        $!jf_INPUT_MAPPING = JR.c('org::allbinary::game::configuration::feature::InputFeature').new.jinit_InputFeature_1('Input Mapping');
        $!jf_MULTI_KEY_PRESS = JR.c('org::allbinary::game::configuration::feature::InputFeature').new.jinit_InputFeature_1('Multi Key Press');
        $!jf_SINGLE_KEY_REPEAT_PRESS = JR.c('org::allbinary::game::configuration::feature::InputFeature').new.jinit_InputFeature_1('Single Key Repeat Press');
        $!jf_SINGLE_KEY_PRESS = JR.c('org::allbinary::game::configuration::feature::InputFeature').new.jinit_InputFeature_1('Single Key Press');
        self;
    }
    method getInstance_0() {
        $jci_InputFeatureFactory or org::allbinary::game::configuration::feature::InputFeatureFactory.jclinit;
        return $jsf_InputFeatureFactory__instance;
    }
    method jinit_InputFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputFeatureFactory();
        self;
    }
    method isSingleKeyProcessing_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if (($features.isFeature_1($!jf_SINGLE_KEY_REPEAT_PRESS) || $features.isFeature_1($!jf_SINGLE_KEY_PRESS))) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::game::configuration::feature::InputFeatureFactory', org::allbinary::game::configuration::feature::InputFeatureFactory);

