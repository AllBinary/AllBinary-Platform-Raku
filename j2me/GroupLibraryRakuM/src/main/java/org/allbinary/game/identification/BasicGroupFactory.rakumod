# Generated Code Do Not Modify
# package org.allbinary.game.identification
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGroupFactory;
my $jsf_BasicGroupFactory__instance = Any;

class org::allbinary::game::identification::BasicGroupFactory is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_NO_SUCH_GROUP is rw = Any;
    has $.jf_GOOD is rw = Any;
    has $.jf_ENEMY is rw = Any;
    has $.jf_ENEMY_ON_LEVEL is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_GOOD_ARRAY is rw = Any;
    has $.jf_ENEMY_ARRAY is rw = Any;
    has $.jf_ENEMY_ON_LEVEL_ARRAY is rw = Any;
    has $.jf_NONE_ARRAY is rw = Any;

    submethod TWEAK() { $jci_BasicGroupFactory or org::allbinary::game::identification::BasicGroupFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGroupFactory;
        $jci_BasicGroupFactory = True;
        $jsf_BasicGroupFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_BasicGroupFactory or org::allbinary::game::identification::BasicGroupFactory.jclinit; $jsf_BasicGroupFactory__instance }

    method initFields_BasicGroupFactory() {
        $!jf_NAME = 'GROUP_NAME';
        $!jf_NO_SUCH_GROUP = 'No Such Group: ';
        $!jf_GOOD = JR.c('org::allbinary::game::identification::Group').new.jinit_Group_2('Good Guys', JR.i16(0));
        $!jf_ENEMY = JR.c('org::allbinary::game::identification::Group').new.jinit_Group_2('Bad Guys', JR.i16(1));
        $!jf_ENEMY_ON_LEVEL = JR.c('org::allbinary::game::identification::Group').new.jinit_Group_2('Bad Guys on Level', JR.i16(2));
        $!jf_NONE = JR.c('org::allbinary::game::identification::Group').new.jinit_Group_2('Not On A Team', JR.i16(3));
        $!jf_GOOD_ARRAY = [$!jf_GOOD,];
        $!jf_ENEMY_ARRAY = [$!jf_ENEMY,];
        $!jf_ENEMY_ON_LEVEL_ARRAY = [$!jf_ENEMY, $!jf_ENEMY_ON_LEVEL,];
        $!jf_NONE_ARRAY = [$!jf_NONE,];
        self;
    }

    method jinit_BasicGroupFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicGroupFactory();
        self;
    }
    method getInstance_0() {
        $jci_BasicGroupFactory or org::allbinary::game::identification::BasicGroupFactory.jclinit;
        if ((JR.same($jsf_BasicGroupFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_BasicGroupFactory__instance = JR.c('org::allbinary::game::identification::BasicGroupFactory').new.jinit_BasicGroupFactory_0();
        }
        return $jsf_BasicGroupFactory__instance;
    }
}


JR.register('org::allbinary::game::identification::BasicGroupFactory', org::allbinary::game::identification::BasicGroupFactory);

