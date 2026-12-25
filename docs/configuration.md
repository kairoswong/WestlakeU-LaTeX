# Structured configuration

Load `westlakeu` and call `\wlsetup` in the preamble. Calls may be repeated;
only supplied keys change. Commas in a value must be enclosed in braces.
Use `\wlvalue{group/key}` to retrieve a stored value, for example in a
custom template. Unknown groups and keys, invalid choices and invalid Boolean
values are errors. Boolean values are exactly `true` or `false`.

```latex
\usepackage{westlakeu}
\wlsetup{info={name={A. Student},title={Report}},
  style={theme=dark,links=black},report={type=lab},poster={columns=2}}
```

The complete key list follows. The first value shown after each key is its
default; alternatives are separated by `|`. Text values accept LaTeX tokens.

| Group | Key | Default and allowed values |
| --- | --- | --- |
| info | name, id, department, email, title, subtitle | empty text |
| info | school | `Westlake University` (text) |
| info | date | `\today` (text) |
| style | fontset | `auto` \| `windows` \| `mac` \| `linux` \| `overleaf` \| `fandol` \| `none` |
| style | western | `auto` \| `times` \| `libertinus` |
| style | cjk | `auto` \| `yahei` \| `songti` \| `noto` \| `fandol` |
| style | math | `auto` \| `xits` \| `stix2` \| `libertinus` \| `none` |
| style | theme | `light` \| `dark` \| `print` |
| style | anonymize, draft, print, verbose | `false` \| `true` |
| style | links | `colored` \| `black` \| `hidden` |
| report | type | `course` \| `paper` \| `proposal` \| `lab` |
| report | course, instructor, term | empty text |
| beamer | aspectratio | `169` \| `43` |
| beamer | progress, sectionpage, numbering | `true` \| `false` |
| poster | size | `a0` \| `a1` \| `a2` |
| poster | orientation | `portrait` \| `landscape` |
| poster | columns | `2`; positive integer |
| letter | style | `formal` \| `casual` |
| letter | sender, recipient | empty text |
| thesis | degree | `bachelor` \| `master` \| `phd` |
| thesis | type | `thesis` \| `design` \| `proposal` |
| thesis | anonymize | `false` \| `true` |

`style/theme` updates the shared semantic palette, `style/links` configures
hyperref, and `style/verbose` controls WestlakeU diagnostic messages. The
initial theme and verbose values reflect any package options already passed.
All other keys are stored for template consumers; they do **not** yet alter
font selection, anonymization, document metadata, page geometry or template
layout. In particular, class options such as beamer aspect ratio must still be
passed to `\documentclass`. The existing automatic font setup remains active.
