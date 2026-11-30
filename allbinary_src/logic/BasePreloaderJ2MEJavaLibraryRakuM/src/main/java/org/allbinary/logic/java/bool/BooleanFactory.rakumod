# Generated Code Do Not Modify
# package org.allbinary.logic.java.bool
use v6.d;
need JR;
need java::lang::Object;
my $jci_BooleanFactory;
my $jsf_BooleanFactory__instance = Any;

class org::allbinary::logic::java::bool::BooleanFactory is java::lang::Object {
    has $.jf_TRUE is rw = Any;
    has $.jf_FALSE is rw = Any;
    has $.jf_TRUE_STRING is rw = Any;
    has $.jf_FALSE_STRING is rw = Any;
    has $.jf_YES is rw = Any;
    has $.jf_NO is rw = Any;

    submethod TWEAK() { $jci_BooleanFactory or org::allbinary::logic::java::bool::BooleanFactory.jclinit; }

    method jclinit() {
        return if $jci_BooleanFactory;
        $jci_BooleanFactory = True;
        $jsf_BooleanFactory__instance = JR.c('org::allbinary::logic::java::bool::BooleanFactory').new.jinit_BooleanFactory_0();
    }
    method jsget_instance() is rw { $jci_BooleanFactory or org::allbinary::logic::java::bool::BooleanFactory.jclinit; $jsf_BooleanFactory__instance }

    method initFields_BooleanFactory() {
        $!jf_TRUE = True;
        $!jf_FALSE = False;
        $!jf_TRUE_STRING = $!jf_TRUE.toString_0();
        $!jf_FALSE_STRING = $!jf_FALSE.toString_0();
        $!jf_YES = 'yes';
        $!jf_NO = 'no';
        self;
    }

    method jinit_BooleanFactory_0() {
        self.jinit_Object_0();
        self.initFields_BooleanFactory();
        self;
    }
    method getInstance_0() {
        $jci_BooleanFactory or org::allbinary::logic::java::bool::BooleanFactory.jclinit;
        return $jsf_BooleanFactory__instance;
    }
    method toStringb_1($bool is copy) {
        if ($bool) {
            return $!jf_TRUE_STRING;
        } else {
            return $!jf_FALSE_STRING;
        }
    }
}


JR.register('org::allbinary::logic::java::bool::BooleanFactory', org::allbinary::logic::java::bool::BooleanFactory);

