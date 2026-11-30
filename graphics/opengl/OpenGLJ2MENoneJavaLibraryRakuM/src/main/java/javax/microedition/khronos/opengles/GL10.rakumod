# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::khronos::opengles::GL;
my $jci_GL10;

role javax::microedition::khronos::opengles::GL10 does javax::microedition::khronos::opengles::GL {
}

class javax::microedition::khronos::opengles::GL10_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GL10;
        $jci_GL10 = True;
    }
}


JR.register('javax::microedition::khronos::opengles::GL10', javax::microedition::khronos::opengles::GL10);
JR.register('javax::microedition::khronos::opengles::GL10_jstatics', javax::microedition::khronos::opengles::GL10_jstatics);

