# Generated Code Do Not Modify
# package org.allbinary.game.paint.help
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::paint::help::HelpPaintable;
my $jci_BasicInputMappingHelpPaintable;

class org::allbinary::game::paint::help::BasicInputMappingHelpPaintable is org::allbinary::game::paint::help::HelpPaintable {
    has $.jf_gameInputMappingArray is rw = Any;
    has $.jf_NONE is rw = Any;

    submethod TWEAK() { $jci_BasicInputMappingHelpPaintable or org::allbinary::game::paint::help::BasicInputMappingHelpPaintable.jclinit; }

    method jclinit() {
        return if $jci_BasicInputMappingHelpPaintable;
        $jci_BasicInputMappingHelpPaintable = True;
        org::allbinary::game::paint::help::HelpPaintable.jclinit;
    }

    method initFields_BasicInputMappingHelpPaintable() {
        $!jf_NONE = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0().jf_NONE;
        self;
    }
    method jinit_BasicInputMappingHelpPaintable_2($gameInputMappingArray is copy, $basicColor is copy) {
        self.jinit_HelpPaintable_3('Help Screen', JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, $basicColor);
        self.initFields_BasicInputMappingHelpPaintable();
        $!jf_gameInputMappingArray = $gameInputMappingArray;
        self.update_2($!jf_NONE, $!jf_NONE);
        self;
    }
    method update_2($selectedGameKey is copy, $selectedInput is copy) {
        my $gameKeyMapping = JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0();
        my $EQUAL = ' = ';
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $!jf_gameInputMappingArray.elems;
        my $keyInfo = JR.newArray($size, Any);
        my $gameInputMapping = Any;
        my $gameKey = Any;
        my $list = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $gameInputMapping = $!jf_gameInputMappingArray[$index];
            $gameKey = $gameInputMapping.getGameKey_0();
            $list = $gameKeyMapping.getInputMapping_0().getMappedInput_1($gameKey);
            $stringMaker.delete_2(0, $stringMaker.length_0());
            $keyInfo[$index] = $stringMaker.append_1($gameInputMapping.getName_0()).append_1($EQUAL).append_1(self.get_1($list)).toString_0();
        }
        }
        self.org::allbinary::game::paint::help::HelpPaintable::setInputInfoP_1($keyInfo);
    }
    method get_1($keyList is copy) {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $AND = 'and ';
        my $key = Any;
        my $size = $keyList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $key = $keyList.jf_objectArray[$index];
            $stringBuffer.append_1($key.getName_0());
            if ((JR.i32($index + 1) < $keyList.size_0())) {
                if (($keyList.size_0() == 2)) {
                    $stringBuffer.append_1($commonSeps.jf_SPACE).append_1($AND);
                } else {
                    if ((JR.i32($index + 2) == $keyList.size_0())) {
                        $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
                        $stringBuffer.append_1($AND);
                    } else {
                        $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
                    }
                }
            }
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::paint::help::BasicInputMappingHelpPaintable', org::allbinary::game::paint::help::BasicInputMappingHelpPaintable);

