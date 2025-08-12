vim.g["conjure#filetypes"] = { "clojure" }
vim.g["conjure#filetype#clojure"] = "conjure.client.clojure.nrepl"
vim.g["conjure#client#clojure#nrepl#test#current_form_names"] = {
  "deftest",
  "deftest-at",
  "deftest-fixed-at",
  "defspec",
  "defflow",
  "defintegration",
  "init-flow",
  "init-e2e-flow",
  "init-cronjob-flow",
}
vim.g["conjure#log#botright"] = true
vim.g["conjure#log#wrap"] = true
vim.g["conjure#client#clojure#nrepl#eval#auto_require"] = false
vim.g["conjure#client#clojure#nrepl#connection#auto_repl#enabled"] = false
vim.g['conjure#client#clojure#nrepl#mapping#session_fresh'] = 'ff'
vim.g['conjure#client#clojure#nrepl#mapping#run_current_test'] = 'jk'
vim.g['conjure#mapping#eval_buf'] = 'jl'

-- Make LSP diagnostics ignore log file
require("conjure.main").main()
require("conjure.mapping")["on-filetype"]()
