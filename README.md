# Blog

A cybertrain application, compiled to one binary by Spinel.

```sh
cybertrain generate scaffold post title:string body:text
cybertrain db migrate  # gen, apply db/migrate, gen again
cybertrain server      # http://127.0.0.1:3000 (`cybertrain server 4000` for another port)
cybertrain build       # dist/: the binary (views embedded) + public/
```

`spin run gen` (which `db` and `build` run for you; `server` runs
`bin/gen.rb` under CRuby instead) regenerates `gen/` from
db/schema.rb, config/routes.rb and app/; commit `gen/`. `cybertrain server`
answers a Ruby edit at once from a CRuby preview and hands the port
to the compiled binary when its background build finishes (`--spinel`
serves only the compiled binary). In development views under
`app/views/` are read at run time: edit them without rebuilding.
`cybertrain db status` and `cybertrain db rollback 1` reach the
other database commands. `cybertrain db migrate` runs migrations
through `bin/db.rb`; a deployed `dist/blog` runs them with
`./blog migrate`.

`bin/blog.rb` and `bin/db.rb` require `cybertrain/core`, the
framework without its optional subsystems, plus a line for each
one the application uses: `cybertrain generate job` adds
`require "cybertrain/jobs"`, `generate authentication` the jobs,
mailer, `mailer/later` and `rate_limit` lines. Add
`cybertrain/streams`, `cybertrain/feeds`, `cybertrain/mailer` or
`cybertrain/cache` yourself, or `require "cybertrain"` for everything; `spin run gen`
names the line a view's helper needs.

To deploy, copy `dist/` to a machine with the same OS and CPU, then
`cd dist && ./blog migrate && ./blog` (production by default;
set CYBERTRAIN_SECRET_KEY_BASE).

Or deploy with [Kamal](https://kamal-deploy.org): fill in the values
marked CHANGE ME in `config/deploy.yml`, export
KAMAL_REGISTRY_PASSWORD and CYBERTRAIN_SECRET_KEY_BASE (read by
`.kamal/secrets`), commit, then `kamal setup` once and `kamal deploy`
after that. The `Dockerfile` builds the binary inside the image.

`cybertrain test` runs the tests under `test/` (models, controllers,
integration, with the rows of `test/fixtures/*.yml`) as one program;
`cybertrain test test/models/post_test.rb` runs one file and
`cybertrain test -n /title/` the tests whose names match.

On GitHub, `.github/workflows/ci.yml` installs the toolchain the
framework commit in `spin.lock` pins and checks that `spin.lock` and
`gen/` are committed and current, then runs `cybertrain test`.

`AGENTS.md` tells AI coding agents how this application differs
from Rails and how to check their work; `CLAUDE.md` imports it for
Claude Code.
