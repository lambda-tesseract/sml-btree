val (cmd, args) = case List.getItem (CommandLine.arguments ()) of
    NONE => die "Please provide a command."
    | SOME (arg, args) => (arg, args)

val _ = if cmd = "init" 
    then case args of
            name :: [] => init name
            | _ => die "init: please provide a filename"
    else print ("cmd: " ^ cmd ^ "\n");