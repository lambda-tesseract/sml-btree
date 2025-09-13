fun init fname = let
        val file = BinIO.openOut fname
    in
        BinIO.closeOut file
    end