# tree-sitter-tlaplus

[![CI](https://github.com/grammar-grove/tree-sitter-tlaplus/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-tlaplus/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for TLA+, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [tlaplus-community/tree-sitter-tlaplus](https://github.com/tlaplus-community/tree-sitter-tlaplus) and detached from its fork network. Upstream changes are
merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

- A label's body is not checked against operator precedence: `a * lab :: b + c`, which SANY rejects, parses without an
  error. Enforcing it means a second copy of the expression rules for labelled operands.
- The external scanner is inactive during error recovery, so a syntax error inside a junction list or a proof can
  produce error nodes well beyond the offending line. Recovering scanner state from a broken tree is not reliable.
- The scanner state is capped by tree-sitter at 1024 bytes. Junction lists or proofs nested past that (a few hundred
  levels) give a parse error.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained.
