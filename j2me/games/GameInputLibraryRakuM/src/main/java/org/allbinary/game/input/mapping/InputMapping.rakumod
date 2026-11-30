# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputMapping;

class org::allbinary::game::input::mapping::InputMapping is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_mappedList is rw = Any;

    submethod TWEAK() { $jci_InputMapping or org::allbinary::game::input::mapping::InputMapping.jclinit; }

    method jclinit() {
        return if $jci_InputMapping;
        $jci_InputMapping = True;
    }

    method initFields_InputMapping() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $!jf_mappedList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_InputMapping_0() {
        self.jinit_Object_0();
        self.initFields_InputMapping();
        self;
    }
    method getTotalMapped_0() {
        return $!jf_hashtable.size_0();
    }
    method isDefaultNew_0() {
        return False;
    }
    method getDefault_0() {
        return JR.c('org::allbinary::game::input::mapping::InputToGameKeyMapping').getNullInstance_0();
    }
    method removeAll_0() {
        $!jf_hashtable.clear_0();
        $!jf_mappedList.clear_0();
    }
    method remove_2($input is copy, $mappedToInput is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL);
        $stringBuffer.append_1($stringUtil.toString_1($input));
        $stringBuffer.append_1(' == ');
        $stringBuffer.append_1($stringUtil.toString_1($mappedToInput));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'InputMapping::remove');
        my $list = self.getMappedInput_1($input);
        if ($list.contains_1($mappedToInput)) {
            $list.remove_1($mappedToInput);
            $!jf_mappedList.remove_1($mappedToInput);
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1('Removed: ');
            $stringBuffer.append_1($stringUtil.toString_1($input));
            $stringBuffer.append_1(' == ');
            $stringBuffer.append_1($stringUtil.toString_1($mappedToInput));
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'InputMapping::remove');
        } else {
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1('Not Deleted: ');
            $stringBuffer.append_1($stringUtil.toString_1($input));
            $stringBuffer.append_1(' == ');
            $stringBuffer.append_1($stringUtil.toString_1($mappedToInput));
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'InputMapping::remove');
        }
    }
    method addMapping_1($inputToGameKeyMapping is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method add_2($input is copy, $mappedToInput is copy) {
        my $list = self.getMappedInput_1($input);
        if ((!$list.contains_1($mappedToInput))) {
            $list.add_1($mappedToInput);
            $!jf_mappedList.add_1($mappedToInput);
        }
    }
    method isMapped_1($input is copy) {
        return $!jf_mappedList.contains_1($input);
    }
    method getMappedInput_1($id is copy) {
        my $mappingInputCanBeNullList = $!jf_hashtable.get_1($id);
        if ((!($mappingInputCanBeNullList).defined)) {
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $!jf_hashtable.put_2($id, $list);
            return $list;
        }
        return $mappingInputCanBeNullList;
    }
    method getHashtable_0() {
        return $!jf_hashtable;
    }
}


JR.register('org::allbinary::game::input::mapping::InputMapping', org::allbinary::game::input::mapping::InputMapping);

