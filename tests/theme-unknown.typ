// Expected to fail: `info` is not a key inside `theme.blocks`. The CI checks the
// exit code and the message, so this file is what pins the nested unknown-key
// error and its dotted path.
#import "../lib.typ": *

#show: setup-presentation.with(theme: (blocks: (info: blue)))

= Section

== Slide
