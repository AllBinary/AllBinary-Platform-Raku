# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_GL;

role javax::microedition::khronos::opengles::GL {
}

class javax::microedition::khronos::opengles::GL_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GL;
        $jci_GL = True;
    }
}


JR.register('javax::microedition::khronos::opengles::GL', javax::microedition::khronos::opengles::GL);
JR.register('javax::microedition::khronos::opengles::GL_jstatics', javax::microedition::khronos::opengles::GL_jstatics);

