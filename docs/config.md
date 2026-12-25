# Configuration API

`westlakeu` accepts one structured call in the preamble:

```latex
\wlsetup{
  info = {name = {Student}, id = {123}, school = {Westlake University},
          department = {Engineering}, email = {student@example.org},
          title = {Title}, subtitle = {Subtitle}, date = {\today}},
  style = {fontset = auto, theme = light, links = colored,
           assetdir = assets, anonymize = false, draft = false,
           print = false, verbose = false},
  report = {type = course, course = {CS101}, instructor = {Prof. X}, term = {2026 Fall}},
  beamer = {aspectratio = 169, progress = true, sectionpage = true, numbering = true,
            titleimage = {\wlasset{background.jpg}}, supervisor = {Prof. X}},
  poster = {size = a0, orientation = portrait, columns = 2, footer = {Footer}},
  letter = {style = formal, sender = {Student}, recipient = {Prof. X},
            street = {Address}, city = {Hangzhou}, country = {China}, zip = {310000},
            signature = {sign.jpg}},
  thesis = {degree = bachelor, type = thesis, anonymize = false}
}
```

Choice keys reject values outside their documented alternatives. Boolean keys
accept only `true` or `false`; `poster/columns` accepts a positive integer. A
key requires a value and may be assigned once. Unknown keys are errors.
Values can be read by template code with `\wlvalue{group/key}`.

The compatibility helpers `\wlasset{file}` and `\wlgraphicspath{{figures/}}`
resolve files beneath `style/assetdir`; the default is `assets`. The four
conditional helpers accept true and false branches: `\wl@ifanonymize`,
`\wl@ifdraft`, `\wl@ifprint`, and `\wl@ifverbose`.

`theme`, `links`, and `verbose` are applied by the base package. The template
keys are available to the report, letter, beamer, poster, and thesis layers.


## Migrating from the legacy API

Use one structured configuration call instead of defining individual metadata
commands. The compatibility wrappers remain available during the transition
and emit deprecation warnings; they are scheduled for removal in v2.0.

| Legacy API | Structured configuration |
| --- | --- |
| `\name{...}` | `info/name = {...}` |
| `\ID{...}` | `info/id = {...}` |
| `\school{...}` | `info/school = {...}` |
| `\sender{...}` | `letter/sender = {...}` |
| `\recipient{...}` | `letter/recipient = {...}` |
| `\titleimage{...}` | `beamer/titleimage = {...}` |
| `\supervisor{...}` | `beamer/supervisor = {...}` |
| `\footercontent{...}` | `poster/footer = {...}` |
| `../../assets/file` | `\wlasset{file}` |
| `\graphicspath{...}` | `\wlgraphicspath{...}` |

Set a non-default resource directory with
`\wlsetup{style={assetdir = assets}}`. The legacy `\wl@once` macro remains
only as a deprecated compatibility macro; structured configuration keys enforce
single assignment themselves.
