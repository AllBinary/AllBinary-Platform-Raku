# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::AndroidKeyFactory;
my $jci_AndroidAPI1KeyFactory;
my $jsf_AndroidAPI1KeyFactory__instance = Any;

class org::allbinary::game::input::AndroidAPI1KeyFactory is org::allbinary::game::input::AndroidKeyFactory {

    submethod TWEAK() { $jci_AndroidAPI1KeyFactory or org::allbinary::game::input::AndroidAPI1KeyFactory.jclinit; }

    method jclinit() {
        return if $jci_AndroidAPI1KeyFactory;
        $jci_AndroidAPI1KeyFactory = True;
        org::allbinary::game::input::AndroidKeyFactory.jclinit;
        $jsf_AndroidAPI1KeyFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_AndroidAPI1KeyFactory or org::allbinary::game::input::AndroidAPI1KeyFactory.jclinit; $jsf_AndroidAPI1KeyFactory__instance }

    method initFields_AndroidAPI1KeyFactory() {
        self;
    }
    method getInstance_0() {
        $jci_AndroidAPI1KeyFactory or org::allbinary::game::input::AndroidAPI1KeyFactory.jclinit;
        if ((JR.same($jsf_AndroidAPI1KeyFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_AndroidAPI1KeyFactory__instance = JR.c('org::allbinary::game::input::AndroidAPI1KeyFactory').new.jinit_AndroidAPI1KeyFactory_0();
        }
        return $jsf_AndroidAPI1KeyFactory__instance;
    }
    method jinit_AndroidAPI1KeyFactory_0() {
        self.jinit_AndroidKeyFactory_0();
        self.initFields_AndroidAPI1KeyFactory();
        self;
    }
}


JR.register('org::allbinary::game::input::AndroidAPI1KeyFactory', org::allbinary::game::input::AndroidAPI1KeyFactory);

