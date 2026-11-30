# Generated Code Do Not Modify
# package org.allbinary.game.ag.life
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::life::LifeInterface;
my $jci_Life;
my $jsf_Life__NO_LIFE = Any;

class org::allbinary::game::ag::life::Life is java::lang::Object does org::allbinary::game::ag::life::LifeInterface {
    has $.jf_lives is rw = 0;
    has $.jf_startLives is rw = 0;
    has $.jf_maxlives is rw = 0;

    submethod TWEAK() { $jci_Life or org::allbinary::game::ag::life::Life.jclinit; }

    method jclinit() {
        return if $jci_Life;
        $jci_Life = True;
        $jsf_Life__NO_LIFE = JR.c('org::allbinary::game::ag::life::Life').createLife_0();
    }
    method jsget_NO_LIFE() is rw { $jci_Life or org::allbinary::game::ag::life::Life.jclinit; $jsf_Life__NO_LIFE }

    method initFields_Life() {
        self;
    }
    method createLife_0() {
        $jci_Life or org::allbinary::game::ag::life::Life.jclinit;
        {
            return JR.c('org::allbinary::game::ag::life::Life').new.jinit_Life_2(JR.i16(0), JR.i16(0));
            CATCH { default {
                my $jcaughtN66081 = JR.caught($_);
                if (JR.instanceOf($jcaughtN66081, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN66081;
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                } else {
                    JR.throw($jcaughtN66081);
                }
            } }
        }
    }
    method jinit_Life_2($lives is copy, $maxlives is copy) {
        self.jinit_Object_0();
        self.initFields_Life();
        $!jf_maxlives = $maxlives;
        if (($lives > $!jf_maxlives)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('To Many Lives'));
        }
        $!jf_lives = $lives;
        $!jf_startLives = $lives;
        self;
    }
    method get_0() {
        return $!jf_lives;
    }
    method set_1($lives is copy) {
        $!jf_lives = $lives;
    }
    method reset_0() {
        $!jf_lives = $!jf_startLives;
    }
    method add_1($lives is copy) {
        if ((!self.reachedLimit_0())) {
            if ((JR.i32($!jf_lives + $lives) <= self.getMaxlives_0())) {
                $!jf_lives = JR.i16((JR.i32($!jf_lives + $lives)));
            } else {
                $!jf_lives = self.getMaxlives_0();
            }
        }
    }
    method isAlive_0() {
        if (($!jf_lives <= 0)) {
            return False;
        } else {
            return True;
        }
    }
    method getMaxlives_0() {
        return $!jf_maxlives;
    }
    method reachedLimit_0() {
        if ((($!jf_lives > $!jf_maxlives) || ($!jf_lives < 0))) {
            return True;
        } else {
            return False;
        }
    }
    method deaths_1($lives is copy) {
        if ((!self.reachedLimit_0())) {
            if ((JR.i32($!jf_lives - $lives) >= 0)) {
                $!jf_lives = JR.i16((JR.i32($!jf_lives - $lives)));
            } else {
                $!jf_lives = 0;
            }
        }
    }
    method getStartLives_0() {
        return $!jf_startLives;
    }
    method setStartLives_1($startLives is copy) {
        $!jf_startLives = $startLives;
    }
}


JR.register('org::allbinary::game::ag::life::Life', org::allbinary::game::ag::life::Life);

