# What is known about apps and websites

Guardian is a free app that shows what the apps on your own phone do, and grades
them. This is the public part of it: facts about the companies behind apps, each
with its source, and lists of who owns which domain. It comes with Guardian, so
everyone who installs it has all of it, without asking a server.

**Something wrong or missing?** Open an issue or a pull request with a link to a
source. This goes for the companies described here too.

## Facts

What public sources say about the companies behind apps. One file for each app,
named after its package. Git keeps every earlier version.

- **Nothing about any person goes in here**: nothing seen on someone's phone, no
  answers they gave, no list of the apps they have.
- A fact has a short text, the question it belongs to, who says so (`source`,
  `company`), a link, the date of the source, and an exact `quote` where there
  is one. Without a link it is not a fact.
- `effect` is what it means for you: `serious`, `bad`, `neutral`, `good`.
- `kind` is what the grading rules look at: `breach`, `fine`, `sensitive_data`,
  `ads`, `ai_training`, `opt_out`, `denial`.
- `unsure` says what could not be confirmed. A page someone only summarised is not
  a source: open it, and quote it.
- `unchecked` means that the quote was not found on the page by the program that
  looked. Such a fact is shown, but does not count.
- `missing` lists the questions nobody looked into. Without it, a file with no
  breach in it says that there is none.
- What a company says about itself stays apart from what others found. Texts say
  what happened, not what to think of it.
- A mistake is corrected in the file; Guardian refuses files without a date, a
  link or a known kind.

Questions: 1 safe, 2 worth it for me, 3 what they get, 4 relationship,
5 alternatives.

Websites will use the same format, in `sites/<domain>.json`.

## lists/

`owners.tsv`, `trackers.tsv` and `packages.tsv` are made by `update-lists.sh`
from [Tracker Radar](https://github.com/duckduckgo/tracker-radar) and
[tracker-blocklists](https://github.com/duckduckgo/tracker-blocklists) by
DuckDuckGo, shortened to domain, company and app. They are under
[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): name the
source, no commercial use, the same licence for what is made from them.

`additions.json` is Guardian's own: trackers that are missing there, each with
a page that says what the company does; better known names of companies; and
browsers. Known to be missing: Google's `app-measurement.com` and
`firebaselogging.googleapis.com`, for want of a page to cite.

## Licence

Everything here is under [CC BY-NC-SA 4.0](LICENSE), the licence of the lists it
builds on: share and change it, name the source, do not sell it, and pass it on
under the same licence. Quotes belong to those who wrote them.
