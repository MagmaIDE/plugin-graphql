# Pure-Janet JetBrains-style language intelligence for graphql.

(def- graphql-keywords ["query" "mutation" "subscription" "fragment" "on" "type" "interface" "union" "enum" "input" "scalar" "schema" "extend" "directive" "implements" "true" "false" "null"])
(def- graphql-stdlib ["ID" "String" "Int" "Float" "Boolean" "@deprecated" "@skip" "@include"])
(def- graphql-symbol-rules [["type " "struct"] ["interface " "interface"] ["input " "struct"] ["enum " "enum"] ["union " "enum"] ["scalar " "class"]])
(def- graphql-import-prefixes [])

(lang-intel/define "graphql"
  {:keywords graphql-keywords
    :completions (janet-intel/context-completions "graphql" graphql-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "graphql" buf path text graphql-symbol-rules graphql-import-prefixes))
    :hover (janet-intel/hover-with-ast "graphql")
    :inspections [(janet-intel/todo-inspection "graphql")
                  (janet-intel/trailing-ws-inspection "graphql")]
    :intentions [(janet-intel/flip-eq-intention "graphql")
                 (janet-intel/doc-comment-intention "graphql" "#")]})
