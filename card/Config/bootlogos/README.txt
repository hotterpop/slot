Random boot logos
=================

Put any number of boot logo .bmp files in this folder. At each boot slot
picks one at random and installs it, never the same one twice in a row when
there is a choice. The bootloader draws the logo before slot runs, so each
pick shows at the next power-on.

Each file must be a 24-bit, uncompressed .bmp at your screen's size (720x480
on the RG SP). placeholder-1.bmp and placeholder-2.bmp only show where yours
go: delete them once you've added your own. Anything that isn't a .bmp, like
this file, is ignored.

The pick is copied to Config/bootlogo.bmp, so keep a copy of a logo you like
in this folder. Delete the folder to go back to a single Config/bootlogo.bmp.
