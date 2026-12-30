(* Emit a single restricted C translation unit. Only the external ccomp
   qualification path may claim CompCert execution. *)
external checked_plan : string array -> string = "session_plan"

let () =
  let plan = checked_plan Sys.argv in
  if plan = "" then (prerr_endline "ATTO-E-BACKEND-SESSION"; exit 1);
  Printf.printf {|extern int atto_native_launch_session(int, char **, const char *, const char *, const char *, const char *);
int main(int argc, char **argv) {
  return atto_native_launch_session(argc, argv, "archive_store", "session_blocking", "%s", "%s");
}
%!|} Sys.argv.(5) plan
