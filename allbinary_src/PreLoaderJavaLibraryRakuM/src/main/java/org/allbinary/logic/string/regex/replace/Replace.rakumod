# Generated Code Do Not Modify
# package org.allbinary.logic.string.regex.replace
use v6.d;
need JR;
need java::lang::Object;
my $jci_Replace;

class org::allbinary::logic::string::regex::replace::Replace is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_j2seUtil is rw = Any;
    has $.jf_REPLACERS_ is rw = Any;
    has $.jf_ALL is rw = Any;
    has $.jf_FOUND_KEY is rw = Any;
    has $.jf_hashMap is rw = Any;

    submethod TWEAK() { $jci_Replace or org::allbinary::logic::string::regex::replace::Replace.jclinit; }

    method jclinit() {
        return if $jci_Replace;
        $jci_Replace = True;
    }

    method initFields_Replace() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_j2seUtil = JR.c('org::allbinary::J2SEUtil').getInstance_0();
        $!jf_REPLACERS_ = 'Replacers: ';
        $!jf_ALL = 'all';
        $!jf_FOUND_KEY = 'found key total: ';
        self;
    }
    multi method jinit_Replace_2($key is copy where { !.defined || $_ ~~ Str }, $value is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_Replace();
        $!jf_hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_hashMap.put_2([$key,], [$value,]);
        self;
    }
    multi method jinit_Replace_2($keys is copy where { !.defined || $_ ~~ Positional }, $values is copy where { !.defined || $_ ~~ Positional }) {
        self.jinit_Object_0();
        self.initFields_Replace();
        $!jf_hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_hashMap.put_2($keys, $values);
        self;
    }
    method jinit_Replace_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_Replace();
        $!jf_hashMap = $hashMap;
        self;
    }
    method all_1($replace is copy) {
        return self.upTo_2($replace, JR.c('java::lang::Integer').jsget_MIN_VALUE);
    }
    method upTo_2($replace is copy, $total is copy) {
        my $newStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $totalNumberOfReplaces = 0;
        my $keys = Any;
        my $values = Any;
        my $keyArray = $!jf_j2seUtil.getHashMapAsArray_1($!jf_hashMap);
        my $size = $keyArray.elems;
        {
            my $index2 = 0;
            loop (; ($index2 < $size); JR.inc('INT', $index2, 1)) {
            $keys = $keyArray[$index2];
            $values = $!jf_hashMap.get_1($keys);
            my $foundTotal = 0;
            my $index = 0;
            my $nextKey = Any;
            my $end = 0;
            my $nextSecondKey = Any;
            my $begin2 = 0;
            while (($index < $replace.length_0())) {
                my $begin = $replace.indexOf_2($keys[0], $index);
                if (($begin != JR.i32(-1))) {
                    JR.inc('LONG', $foundTotal, 1);
                    if ((JR.irem($foundTotal, 100) == 0)) {
                        JR.c('java::lang::System').jsget_out.println_1((JR.s($!jf_FOUND_KEY) ~ JR.str($foundTotal)));
                    }
                    $nextKey = $keys[0];
                    $end = JR.i32($begin + $nextKey.length_0());
                    $newStringBuffer.delete_2(0, $newStringBuffer.length_0());
                    $newStringBuffer.append_1($replace.substring_2(0, $begin));
                    $newStringBuffer.append_1($values[0]);
                    $index = $newStringBuffer.length_0();
                    $newStringBuffer.append_1($replace.substring_2($end, $replace.length_0()));
                    $replace = $newStringBuffer.toString_0();
                    if (($keys.elems > 1)) {
                        $nextSecondKey = $keys[1];
                        $begin2 = $replace.indexOf_2($nextSecondKey, $index);
                        if (($begin2 != JR.i32(-1))) {
                            my $end2 = JR.i32($begin2 + $nextSecondKey.length_0());
                            $newStringBuffer.delete_2(0, $newStringBuffer.length_0());
                            $newStringBuffer.append_1($replace.substring_2(0, $begin2));
                            $newStringBuffer.append_1($values[1]);
                            $index = $newStringBuffer.length_0();
                            $newStringBuffer.append_1($replace.substring_2($end2, $replace.length_0()));
                            $replace = $newStringBuffer.toString_0();
                        }
                    }
                    JR.inc('INT', $totalNumberOfReplaces, 1);
                    if ((($total != JR.c('java::lang::Integer').jsget_MIN_VALUE) && ($totalNumberOfReplaces >= $total))) {
                        last;
                    }
                } else {
                    last;
                }
            }
        }
        }
        if (($totalNumberOfReplaces > 0)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_REPLACE)) {
                $!jf_logUtil.putF_3((JR.s('Total Number Of Replaces: ') ~ JR.str($totalNumberOfReplaces)), self, $!jf_ALL);
            }
        }
        return $replace;
    }
    method line_1($replace is copy) {
        my $newStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $totalNumberOfReplaces = 0;
        my $key = Any;
        my $value = Any;
        my $keyArray = $!jf_j2seUtil.getHashMapAsArray_1($!jf_hashMap);
        my $size = $keyArray.elems;
        {
            my $index2 = 0;
            loop (; ($index2 < $size); JR.inc('INT', $index2, 1)) {
            $key = $keyArray[$index2];
            $value = $!jf_hashMap.get_1($key);
            my $index = 0;
            while (($index < $replace.length_0())) {
                $newStringBuffer.delete_2(0, $newStringBuffer.length_0());
                my $begin = $replace.indexOf_2($key, $index);
                if (($begin != JR.i32(-1))) {
                    JR.c('java::lang::System').jsget_out.println_1($!jf_FOUND_KEY);
                    my $end = JR.i32($replace.indexOf_2(10, JR.i32($begin + $key.length_0())) + 1);
                    if (($end >= 0)) {
                        $newStringBuffer.append_1($replace.substring_2(0, $begin));
                        $index = $newStringBuffer.length_0();
                        $newStringBuffer.append_1($replace.substring_2($end, $replace.length_0()));
                        $replace = $newStringBuffer.toString_0();
                        JR.inc('INT', $totalNumberOfReplaces, 1);
                    }
                } else {
                    last;
                }
            }
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_REPLACE)) {
            $!jf_logUtil.putF_3((JR.s('Total Number Of Replaces: ') ~ JR.str($totalNumberOfReplaces)), self, $!jf_ALL);
        }
        return $replace;
    }
    method main_1($args is copy) {
        $jci_Replace or org::allbinary::logic::string::regex::replace::Replace.jclinit;
        {
            my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
            my $appUrlGlobals = JR.c('org::allbinary::globals::AppUrlGlobals').new.jinit_AppUrlGlobals_0();
            $appUrlGlobals.setWebappPath_1('G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools');
            JR.c('org::allbinary::globals::URLGLOBALS').init_1($appUrlGlobals);
            my $testString = "\"super gun\" big tank \"goodgunriflegun";
            my $replace = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2('gun', 'abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz');
            JR.c('java::lang::System').jsget_out.println_1((JR.s('Old String: ') ~ JR.s($testString)));
            $testString = $replace.all_1($testString);
            JR.c('java::lang::System').jsget_out.println_1((JR.s('New String: ') ~ JR.s($testString)));
            my $replaceCat = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2('abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz', $stringUtil.jf_EMPTY_STRING);
            $testString = $replaceCat.all_1($testString);
            JR.c('java::lang::System').jsget_out.println_1((JR.s('New String: ') ~ JR.s($testString)));
            CATCH { default {
                my $jcaughtN73801 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73801, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73801;
                } else {
                    JR.throw($jcaughtN73801);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::string::regex::replace::Replace', org::allbinary::logic::string::regex::replace::Replace);

