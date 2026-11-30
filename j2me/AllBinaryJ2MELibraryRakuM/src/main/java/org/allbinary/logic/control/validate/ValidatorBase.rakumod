# Generated Code Do Not Modify
# package org.allbinary.logic.control.validate
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::ValidatorBaseInterface;
my $jci_ValidatorBase;
my $jsf_ValidatorBase__instance = Any;

class org::allbinary::logic::control::validate::ValidatorBase is java::lang::Object does org::allbinary::logic::control::validate::ValidatorBaseInterface {

    submethod TWEAK() { $jci_ValidatorBase or org::allbinary::logic::control::validate::ValidatorBase.jclinit; }

    method jclinit() {
        return if $jci_ValidatorBase;
        $jci_ValidatorBase = True;
        $jsf_ValidatorBase__instance = JR.c('org::allbinary::logic::control::validate::ValidatorBase').new.jinit_ValidatorBase_0();
    }
    method jsget_instance() is rw { $jci_ValidatorBase or org::allbinary::logic::control::validate::ValidatorBase.jclinit; $jsf_ValidatorBase__instance }

    method initFields_ValidatorBase() {
        self;
    }
    method getInstance_0() {
        $jci_ValidatorBase or org::allbinary::logic::control::validate::ValidatorBase.jclinit;
        return $jsf_ValidatorBase__instance;
    }
    method jinit_ValidatorBase_0() {
        self.jinit_Object_0();
        self.initFields_ValidatorBase();
        self;
    }
    method isValid_0() {
        return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
    }
    method validationInfo_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method toHashtable_0() {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
    method toList_0() {
        return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
    }
}


JR.register('org::allbinary::logic::control::validate::ValidatorBase', org::allbinary::logic::control::validate::ValidatorBase);

