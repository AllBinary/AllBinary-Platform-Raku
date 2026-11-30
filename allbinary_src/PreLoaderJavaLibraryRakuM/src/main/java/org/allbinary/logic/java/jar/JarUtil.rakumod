# Generated Code Do Not Modify
# package org.allbinary.logic.java.jar
use v6.d;
need JR;
need java::lang::Object;
my $jci_JarUtil;

class org::allbinary::logic::java::jar::JarUtil is java::lang::Object {
    has $.jf_jarURL is rw = Any;

    submethod TWEAK() { $jci_JarUtil or org::allbinary::logic::java::jar::JarUtil.jclinit; }

    method jclinit() {
        return if $jci_JarUtil;
        $jci_JarUtil = True;
    }

    method initFields_JarUtil() {
        self;
    }
    method jinit_JarUtil_1($jarURL is copy) {
        self.jinit_Object_0();
        self.initFields_JarUtil();
        $!jf_jarURL = $jarURL;
        self;
    }
    method show_0() {
        my $cache = JR.newArray(1024, 0);
        {
            my $conn = $!jf_jarURL.openConnection_0();
            my $jis = JR.c('java::util::jar::JarInputStream').new.jinit_JarInputStream_1($conn.getInputStream_0());
            while (True) {
                my $entry = $jis.getNextJarEntry_0();
                if ((($entry).defined)) {
                    if ((!$entry.isDirectory_0())) {
                        my $offset = 0;
                        my $i = 0;
                        while ((!JR.same((($i = $jis.read_3($cache, $offset, JR.i32($cache.elems - $offset)))), JR.i32(-1)))) {
                            $offset = JR.i32($offset + $i);
                            if (($offset >= $cache.elems)) {
                                my $newcache = JR.newArray(JR.i32($cache.elems + 1024), 0);
                                JR.c('java::lang::System').arraycopy_5($cache, 0, $newcache, 0, $cache.elems);
                                $cache = $newcache;
                            }
                        }
                        my $tmp = JR.newArray($offset, 0);
                        JR.c('java::lang::System').arraycopy_5($cache, 0, $tmp, 0, $offset);
                        JR.c('java::lang::System').jsget_out.println_1($entry.getName_0());
                    }
                } else {
                    last;
                }
            }
            CATCH { default {
                my $jcaughtN67111 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67111, JR.c('java::io::IOException'))) {
                    my $ex = $jcaughtN67111;
            JR.c('java::lang::System').jsget_err.println_1($ex);
            $ex.printStackTrace_0();
                } else {
                    JR.throw($jcaughtN67111);
                }
            } }
        }
    }
    method main_1($args is copy) {
        $jci_JarUtil or org::allbinary::logic::java::jar::JarUtil.jclinit;
        JR.c('org::allbinary::logic::java::jar::JarUtil').new.jinit_JarUtil_1(JR.c('java::net::URL').new.jinit_URL_1('file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar')).show_0();
    }
}


JR.register('org::allbinary::logic::java::jar::JarUtil', org::allbinary::logic::java::jar::JarUtil);

