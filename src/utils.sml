(*
Permission to use, copy, modify, and/or distribute this software for
any purpose with or without fee is hereby granted.

THE SOFTWARE IS PROVIDED “AS IS” AND THE AUTHOR DISCLAIMS ALL
WARRANTIES WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES
OF MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE
FOR ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY
DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN
AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT
OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
*)

fun fputs f s = TextIO.output (f, s)
fun fputc f c = TextIO.output1 (f, c)
fun fputsln f s = (fputs f s; fputc f #"\n")

val eputs = fputs TextIO.stdErr
val eputc = fputc TextIO.stdErr
val eputsln = fputsln TextIO.stdErr

val puts = fputs TextIO.stdOut
val putc = fputc TextIO.stdOut
val putsln = fputsln TextIO.stdOut

fun die s = (eputsln s; OS.Process.exit OS.Process.failure)

exception NotImplemented
