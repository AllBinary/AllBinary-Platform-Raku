# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::mapping::InputMapping;
my $jci_InputToGameKeyMapping;
my $jsf_InputToGameKeyMapping__instance = Any;

class org::allbinary::game::input::mapping::InputToGameKeyMapping is org::allbinary::game::input::mapping::InputMapping {
    has $.jf_gameKeyFactory is rw = Any;
    has $.jf_mappedGameKeys is rw = Any;
    has $.jf_platformToGameKeyMapping is rw = Any;
    has $.jf_negativePlatformToGameKeyMapping is rw = Any;

    submethod TWEAK() { $jci_InputToGameKeyMapping or org::allbinary::game::input::mapping::InputToGameKeyMapping.jclinit; }

    method jclinit() {
        return if $jci_InputToGameKeyMapping;
        $jci_InputToGameKeyMapping = True;
        org::allbinary::game::input::mapping::InputMapping.jclinit;
        $jsf_InputToGameKeyMapping__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_InputToGameKeyMapping or org::allbinary::game::input::mapping::InputToGameKeyMapping.jclinit; $jsf_InputToGameKeyMapping__instance }

    method initFields_InputToGameKeyMapping() {
        $!jf_gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
        $!jf_mappedGameKeys = [$!jf_gameKeyFactory.jf_UP, $!jf_gameKeyFactory.jf_DOWN, $!jf_gameKeyFactory.jf_LEFT, $!jf_gameKeyFactory.jf_RIGHT,];
        $!jf_platformToGameKeyMapping = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        $!jf_negativePlatformToGameKeyMapping = JR.newArray(0, Any);
        self;
    }
    method getNullInstance_0() {
        $jci_InputToGameKeyMapping or org::allbinary::game::input::mapping::InputToGameKeyMapping.jclinit;
        if ((JR.same($jsf_InputToGameKeyMapping__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_InputToGameKeyMapping__instance = JR.c('org::allbinary::game::input::mapping::InputToGameKeyMapping').new.jinit_InputToGameKeyMapping_0();
        }
        return $jsf_InputToGameKeyMapping__instance;
    }
    method jinit_InputToGameKeyMapping_0() {
        self.jinit_InputMapping_0();
        self.initFields_InputToGameKeyMapping();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        self.clear_0();
        self;
    }
    method clear_0() {
        {
            my $index = JR.i32($!jf_platformToGameKeyMapping.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_platformToGameKeyMapping[$index] = $!jf_gameKeyFactory.jf_NONE;
        }
        }
    }
    method removeAll_0() {
        self.org::allbinary::game::input::mapping::InputMapping::removeAll_0();
        self.clear_0();
    }
    method addMapping_1($inputToGameKeyMapping is copy) {
        {
            my $index = JR.i32($inputToGameKeyMapping.getMaxMappable_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $input = $inputToGameKeyMapping.getInstance_1($index);
            if ((!JR.same($input, $!jf_gameKeyFactory.jf_NONE))) {
                self.addAll_2($input, $inputToGameKeyMapping.getMappedInput_1($input));
            }
        }
        }
    }
    method addAll_2($input is copy, $list is copy) {
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $mappedToInput = $list.jf_objectArray[$index];
            self.add_2($input, $mappedToInput);
        }
        }
    }
    method add_2($input is copy, $mappedToInput is copy) {
        self.org::allbinary::game::input::mapping::InputMapping::add_2($input, $mappedToInput);
        self.set_2($input, $mappedToInput);
    }
    method remove_2($input is copy, $mappedToInput is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($input)).append_1(' == ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($mappedToInput)).toString_0(), self, 'InputToGameKeyMapping::remove');
        self.org::allbinary::game::input::mapping::InputMapping::remove_2($input, $mappedToInput);
        self.set_2($input, $!jf_gameKeyFactory.jf_NONE);
    }
    method set_2($input is copy, $mappedToInput is copy) {
        my $id = $mappedToInput.getId_0();
        if ((($id >= 0) && ($id < $!jf_platformToGameKeyMapping.elems))) {
            $!jf_platformToGameKeyMapping[$id] = $input;
        }
    }
    method getMaxMappable_0() {
        return $!jf_platformToGameKeyMapping.elems;
    }
    method getReverseInstance_1($id is copy) {
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $!jf_platformToGameKeyMapping.elems); JR.inc('INT', $index, 1)) {
            if (($!jf_platformToGameKeyMapping[$index].getId_0() == $id)) {
                my $input = $inputFactory.getInstanceById_1($index);
                if ((($input).defined)) {
                    $list.add_1($input);
                }
            }
        }
        }
        return $list;
    }
    method initGameKey_2($canvas is copy, $gameKey is copy) {
        my $key = $canvas.getKeyCode_1($gameKey.getId_0());
        if ((($key < 0) && (JR.i32(-$key) < $!jf_negativePlatformToGameKeyMapping.elems))) {
            $!jf_negativePlatformToGameKeyMapping[JR.i32(-$key)] = $gameKey;
        } elsif (($key > 0)) {
            if ((JR.same($!jf_platformToGameKeyMapping[$key], $!jf_gameKeyFactory.jf_NONE))) {
                $!jf_platformToGameKeyMapping[$key] = $gameKey;
            }
        } else {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($gameKey.toString_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON_SEP).appendint_1($key).toString_0(), self, self.jf_commonStrings.jf_INIT, JR.c('java::lang::Exception').new.jinit_Exception_0());
        }
    }
    method getSmallestCanvasGameKeyCode_1($canvas is copy) {
        my $nextKey = 0;
        my $smallestKey = 0;
        {
            my $index = $!jf_mappedGameKeys.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $nextKey = $canvas.getKeyCode_1($!jf_mappedGameKeys[$index].getId_0());
            if (($nextKey < $smallestKey)) {
                $smallestKey = $nextKey;
            }
        }
        }
        return $smallestKey;
    }
    method init_1($canvas is copy) {
        {
            my $negativePlatformToGameKeyMapping = JR.newArray(0, Any);
            my $smallestKey = self.getSmallestCanvasGameKeyCode_1($canvas);
            if (($smallestKey < 0)) {
                JR.inc('INT', $smallestKey, -1);
                if (($smallestKey < JR.i32(-256))) {
                    $smallestKey = JR.i32(-256);
                }
                $negativePlatformToGameKeyMapping = JR.newArray(JR.i32(-$smallestKey), Any);
                {
                    my $index = $negativePlatformToGameKeyMapping.elems;
                    loop (; (JR.inc('INT', $index, -1) >= 0); ) {
                    $negativePlatformToGameKeyMapping[$index] = $!jf_gameKeyFactory.jf_NONE;
                }
                }
                $!jf_negativePlatformToGameKeyMapping = $negativePlatformToGameKeyMapping;
            }
            {
                my $index = $!jf_mappedGameKeys.elems;
                loop (; (JR.inc('INT', $index, -1) >= 0); ) {
                self.initGameKey_2($canvas, $!jf_mappedGameKeys[$index]);
            }
            }
            CATCH { default {
                my $jcaughtN78354 = JR.caught($_);
                if (True) {
                    my $t = $jcaughtN78354;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_INIT, $t);
                } else {
                    JR.throw($jcaughtN78354);
                }
            } }
        }
    }
    method getInstanceForCanvas_2($canvas is copy, $id is copy) {
        if ((($id >= 0) && ($id < $!jf_platformToGameKeyMapping.elems))) {
            return $!jf_platformToGameKeyMapping[$id];
        } elsif ((($id < 0) && (JR.i32(-$id) < $!jf_negativePlatformToGameKeyMapping.elems))) {
            return $!jf_negativePlatformToGameKeyMapping[JR.i32(-$id)];
        } else {
            return $!jf_gameKeyFactory.jf_NONE;
        }
    }
    method getInstance_1($id is copy) {
        if ((($id >= 0) && ($id < $!jf_platformToGameKeyMapping.elems))) {
            return $!jf_platformToGameKeyMapping[$id];
        } elsif ((($id < 0) && (JR.i32(-$id) < $!jf_negativePlatformToGameKeyMapping.elems))) {
            return $!jf_negativePlatformToGameKeyMapping[JR.i32(-$id)];
        } else {
            return $!jf_gameKeyFactory.jf_NONE;
        }
    }
}


JR.register('org::allbinary::game::input::mapping::InputToGameKeyMapping', org::allbinary::game::input::mapping::InputToGameKeyMapping);

