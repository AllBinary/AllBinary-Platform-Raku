# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::combat::destroy::DestroyableInterface;
my $jci_DestroyableBaseBehavior;
my $jsf_DestroyableBaseBehavior__instance = Any;

class org::allbinary::game::combat::destroy::DestroyableBaseBehavior is java::lang::Object does org::allbinary::game::combat::destroy::DestroyableInterface {

    submethod TWEAK() { $jci_DestroyableBaseBehavior or org::allbinary::game::combat::destroy::DestroyableBaseBehavior.jclinit; }

    method jclinit() {
        return if $jci_DestroyableBaseBehavior;
        $jci_DestroyableBaseBehavior = True;
        $jsf_DestroyableBaseBehavior__instance = JR.c('org::allbinary::game::combat::destroy::DestroyableBaseBehavior').new.jinit_DestroyableBaseBehavior_0();
    }
    method jsget_instance() is rw { $jci_DestroyableBaseBehavior or org::allbinary::game::combat::destroy::DestroyableBaseBehavior.jclinit; $jsf_DestroyableBaseBehavior__instance }

    method initFields_DestroyableBaseBehavior() {
        self;
    }

    method jinit_DestroyableBaseBehavior_0() {
        self.jinit_Object_0();
        self.initFields_DestroyableBaseBehavior();
        self;
    }
    method getInstance_0() {
        $jci_DestroyableBaseBehavior or org::allbinary::game::combat::destroy::DestroyableBaseBehavior.jclinit;
        return $jsf_DestroyableBaseBehavior__instance;
    }
    method getName_0() {
        return JR.getClass(self).getName_0();
    }
    method isDestroyed_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
    }
    method setDestroyed_1($destroyed is copy) {
    }
}


JR.register('org::allbinary::game::combat::destroy::DestroyableBaseBehavior', org::allbinary::game::combat::destroy::DestroyableBaseBehavior);

