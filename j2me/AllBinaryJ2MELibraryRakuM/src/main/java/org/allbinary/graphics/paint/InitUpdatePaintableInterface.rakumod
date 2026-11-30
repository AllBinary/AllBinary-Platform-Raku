# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::InitInterface;
need org::allbinary::init::UpdateInterface;
need org::allbinary::graphics::paint::PaintableInterface;
my $jci_InitUpdatePaintableInterface;

role org::allbinary::graphics::paint::InitUpdatePaintableInterface does org::allbinary::init::InitInterface does org::allbinary::init::UpdateInterface does org::allbinary::graphics::paint::PaintableInterface {
}

class org::allbinary::graphics::paint::InitUpdatePaintableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InitUpdatePaintableInterface;
        $jci_InitUpdatePaintableInterface = True;
    }
}


JR.register('org::allbinary::graphics::paint::InitUpdatePaintableInterface', org::allbinary::graphics::paint::InitUpdatePaintableInterface);
JR.register('org::allbinary::graphics::paint::InitUpdatePaintableInterface_jstatics', org::allbinary::graphics::paint::InitUpdatePaintableInterface_jstatics);

