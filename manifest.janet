# Graphql language plugin — GraphQL schemas and operations.
(plugin/define
  {:name "graphql"
   :version "0.1.0"
   :description "GraphQL language support — LSP"
   :author "MagmaIDE"
   :homepage "https://github.com/MagmaIDE/plugin-graphql"
   :entry "main.janet"
   :languages ["graphql"]
   :extensions {"graphql" ["graphql" "gql"]}
   :lsp {"graphql" {:single-file true}}
   :capabilities [:process-execution :editor-access]})
