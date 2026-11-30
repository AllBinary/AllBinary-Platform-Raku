# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchButtonFactory;
my $jsf_TouchButtonFactory__SINGLETON = Any;

class org::allbinary::input::motion::button::TouchButtonFactory is java::lang::Object {
    has $.jf_LIST is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_savedList is rw = Any;
    has $.jf_saved is rw = False;

    submethod TWEAK() { $jci_TouchButtonFactory or org::allbinary::input::motion::button::TouchButtonFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonFactory;
        $jci_TouchButtonFactory = True;
        $jsf_TouchButtonFactory__SINGLETON = JR.c('org::allbinary::input::motion::button::TouchButtonFactory').new.jinit_TouchButtonFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_TouchButtonFactory or org::allbinary::input::motion::button::TouchButtonFactory.jclinit; $jsf_TouchButtonFactory__SINGLETON }

    method initFields_TouchButtonFactory() {
        $!jf_LIST = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        $!jf_list = $!jf_LIST;
        $!jf_savedList = $!jf_LIST;
        $!jf_saved = False;
        self;
    }
    method getInstance_0() {
        $jci_TouchButtonFactory or org::allbinary::input::motion::button::TouchButtonFactory.jclinit;
        return $jsf_TouchButtonFactory__SINGLETON;
    }
    method jinit_TouchButtonFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchButtonFactory();
        self;
    }
    method defaultList_0() {
        $!jf_list = $!jf_LIST;
        self.toggle_2(False, $!jf_LIST);
    }
    method toggle_2($save is copy, $list is copy) {
        if ((!JR.same($list, JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0()))) {
            $!jf_savedList = $list;
            if ((!$!jf_saved)) {
                $!jf_list = $!jf_savedList;
            }
        } else {
            if ($save) {
                if ((!$!jf_saved)) {
                    $!jf_saved = True;
                    $!jf_savedList = $!jf_list;
                    $!jf_list = $!jf_LIST;
                } else {
                }
            } else {
                $!jf_list = $!jf_savedList;
                $!jf_saved = False;
            }
        }
    }
    method setList_1($list is copy) {
        if ((!($list).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Null List'));
        }
        $!jf_list = $list;
    }
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonFactory', org::allbinary::input::motion::button::TouchButtonFactory);

