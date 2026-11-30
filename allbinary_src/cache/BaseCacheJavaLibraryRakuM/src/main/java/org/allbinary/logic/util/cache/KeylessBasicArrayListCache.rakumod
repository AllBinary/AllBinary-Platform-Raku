# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::IndexedBasicArrayListCache;
my $jci_KeylessBasicArrayListCache;

class org::allbinary::logic::util::cache::KeylessBasicArrayListCache is org::allbinary::logic::util::cache::IndexedBasicArrayListCache {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;

    submethod TWEAK() { $jci_KeylessBasicArrayListCache or org::allbinary::logic::util::cache::KeylessBasicArrayListCache.jclinit; }

    method jclinit() {
        return if $jci_KeylessBasicArrayListCache;
        $jci_KeylessBasicArrayListCache = True;
        org::allbinary::logic::util::cache::IndexedBasicArrayListCache.jclinit;
    }

    method initFields_KeylessBasicArrayListCache() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        self;
    }
    method jinit_KeylessBasicArrayListCache_0() {
        self.jinit_IndexedBasicArrayListCache_0();
        self.initFields_KeylessBasicArrayListCache();
        self;
    }
    method get_0() {
        {
            if ((self.jf_index >= self.jf_list.size_0())) {
                self.addDefault_0();
            }
            my $list = self.getAt_1((self.jf_index++));
            return $list;
            CATCH { default {
                my $jcaughtN68061 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68061, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68061;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET, $e);
            return $!jf_basicArrayListUtil.getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN68061);
                }
            } }
        }
    }
    method clear_0() {
        self.org::allbinary::logic::util::cache::IndexedBasicArrayListCache::clear_0();
        my $basicArrayList = Any;
        {
            my $index = JR.i32(self.jf_list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $basicArrayList = (self.jf_list.jf_objectArray[$index]);
            $basicArrayList.clear_0();
        }
        }
    }
    method log_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('S: ');
        $stringBuffer.appendint_1(self.jf_list.size_0());
        my $S_LABEL = ' s: ';
        my $basicArrayList = Any;
        {
            my $index = JR.i32(self.jf_list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $stringBuffer.append_1($S_LABEL);
            $basicArrayList = (self.jf_list.jf_objectArray[$index]);
            $stringBuffer.appendint_1($basicArrayList.size_0());
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::util::cache::KeylessBasicArrayListCache', org::allbinary::logic::util::cache::KeylessBasicArrayListCache);

