# tree-sitter-hack

[![CI](https://github.com/grammar-grove/tree-sitter-hack/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-hack/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for Hack, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [slackhq/tree-sitter-hack](https://github.com/slackhq/tree-sitter-hack) with its history. Upstream changes are
merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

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

## Limits

These parse with errors:

- features HHVM keeps behind an experimental flag: `match` statements, shape splats, shape field punning and shape
  destructuring, and a union written directly in a parameter type (`(A | B) $x`)
- a lambda parameter typed through `self` (`(self::TFoo $x) ==> $x`): `self` is read as a value there, and reading it
  as a type name would change the tree of every other `self` type
- higher-kinded type parameters, which Hack itself rejects

## License

[MIT](LICENSE), with the upstream author's copyright retained. The corpus also contains test cases from the HHVM
Hack test suite, `queries/tags.scm` and its test come from tree-sitter-language-pack, and the grammar was written with
tree-sitter-javascript and tree-sitter-php as guides; all are MIT and listed in [LICENSE](LICENSE).
