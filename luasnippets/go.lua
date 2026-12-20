local ls = require("luasnip")
local s, t, i, c = ls.snippet, ls.text_node, ls.insert_node, ls.choice_node
local fmt = require("luasnip.extras.fmt").fmt

return {
  s("ve", fmt(
    [[
{}, err := {}
if err != nil {{
	{}
}}
{}]],
    {
      i(1, "val"),
      i(2, "fn()"),
      c(3, {
        t("return err"),
        t("return nil, err"),
        fmt('return fmt.Errorf("{}: %w", err)', { i(1, "gagal") }),
        t("log.Fatal(err)"),
      }),
      i(0),
    }
  )),

  s("iferr", fmt(
    [[
if err != nil {{
	{}
}}
{}]],
    {
      c(1, {
        t("return err"),
        t("return nil, err"),
        fmt('return fmt.Errorf("{}: %w", err)', { i(1, "gagal") }),
        t("log.Fatal(err)"),
      }),
      i(0),
    }
  )),
}
