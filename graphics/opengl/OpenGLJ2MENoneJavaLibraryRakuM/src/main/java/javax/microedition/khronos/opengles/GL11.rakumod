# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::khronos::opengles::GL10;
my $jci_GL11;

role javax::microedition::khronos::opengles::GL11 does javax::microedition::khronos::opengles::GL10 {
}

class javax::microedition::khronos::opengles::GL11_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GL11;
        $jci_GL11 = True;
    }
}


JR.register('javax::microedition::khronos::opengles::GL11', javax::microedition::khronos::opengles::GL11);
JR.register('javax::microedition::khronos::opengles::GL11_jstatics', javax::microedition::khronos::opengles::GL11_jstatics);

