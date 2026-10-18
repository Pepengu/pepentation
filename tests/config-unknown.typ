// Expected to fail: `titel` is not a footer key. The CI checks the exit code and
// the message, so this file is what pins the unknown-key error.
#import "../lib.typ": *

#show: setup-presentation.with(footer: (enable: true, titel: "typo"))

= Section

== Slide
