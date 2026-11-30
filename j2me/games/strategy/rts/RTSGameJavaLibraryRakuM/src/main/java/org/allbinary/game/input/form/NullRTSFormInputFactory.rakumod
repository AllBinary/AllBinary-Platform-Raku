# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullRTSFormInputFactory;
my $jsf_NullRTSFormInputFactory__SINGLETON = Any;

class org::allbinary::game::input::form::NullRTSFormInputFactory is java::lang::Object {

    submethod TWEAK() { $jci_NullRTSFormInputFactory or org::allbinary::game::input::form::NullRTSFormInputFactory.jclinit; }

    method jclinit() {
        return if $jci_NullRTSFormInputFactory;
        $jci_NullRTSFormInputFactory = True;
        $jsf_NullRTSFormInputFactory__SINGLETON = JR.c('org::allbinary::game::input::form::RTSFormInput').new.jinit_RTSFormInput_1(JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0().jf_NONE_ARRAY);
    }
    method jsget_SINGLETON() is rw { $jci_NullRTSFormInputFactory or org::allbinary::game::input::form::NullRTSFormInputFactory.jclinit; $jsf_NullRTSFormInputFactory__SINGLETON }

    method initFields_NullRTSFormInputFactory() {
        self;
    }

    method jinit_NullRTSFormInputFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullRTSFormInputFactory();
        self;
    }
    method getInstance_0() {
        $jci_NullRTSFormInputFactory or org::allbinary::game::input::form::NullRTSFormInputFactory.jclinit;
        return $jsf_NullRTSFormInputFactory__SINGLETON;
    }
}


JR.register('org::allbinary::game::input::form::NullRTSFormInputFactory', org::allbinary::game::input::form::NullRTSFormInputFactory);

