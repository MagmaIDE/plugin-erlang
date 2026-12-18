# Pure-Janet JetBrains-style language intelligence for erlang.

(def- erlang-keywords ["after" "and" "andalso" "band" "begin" "bnot" "bor" "bsl" "bsr" "bxor" "case" "catch" "cond" "div" "end" "fun" "if" "let" "not" "of" "or" "orelse" "receive" "rem" "try" "when" "xor" "-module" "-export" "-record" "-define" "-spec" "-type"])
(def- erlang-stdlib ["lists:map" "lists:filter" "lists:foldl" "io:format" "maps:get" "maps:put" "gen_server" "spawn" "self"])
(def- erlang-symbol-rules [["-module(" "module"] ["-record(" "struct"] ["-define(" "constant"]])
(def- erlang-import-prefixes ["-include(" "-include_lib("])

(lang-intel/define "erlang"
  {:keywords erlang-keywords
    :completions (janet-intel/context-completions "erlang" erlang-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "erlang" buf path text erlang-symbol-rules erlang-import-prefixes))
    :hover (janet-intel/hover-with-ast "erlang")
    :inspections [(janet-intel/todo-inspection "erlang")
                  (janet-intel/trailing-ws-inspection "erlang")]
    :intentions [(janet-intel/flip-eq-intention "erlang")
                 (janet-intel/doc-comment-intention "erlang" "%%")]})
