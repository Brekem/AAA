---
name: features-researcher
description: Research new game features on the internet - what recent and upcoming games are doing, what players keep asking for, what tech just became possible, and ideas nobody has shipped yet - then suggest the best ones for this game with sources, fit to its pillars, cost and risk. Use when asked for "features nuevas", "qué más le podemos meter", "lo que nadie ha hecho", "ideas", "cómo hacerlo más grande", after a version is marked done, or when planning the next round. Suggests; the owner decides.
---

# Features researcher

A game that stops growing stops being interesting. This skill finds features worth adding: proven ones the game is
missing, fresh ones from recent releases, and things nobody has shipped yet. It suggests; the owner decides what goes
in.

## 1. Know the game first
Read the project's plan, pillars and current state (design docs, notes, quality bar). Write in two lines: the fantasy,
the core loop, and what the player does in the first hour. Features are judged against this, not against what is
trendy.

Also read the latest scorecard (`docs/quality-bar.md` from `aaa-audit`) if there is one. If a pillar the player meets
in the first 10 minutes is far below the rest, say so first: a new feature on top of a weak floor reads as one more
half-done thing. Still suggest features, but mark which ones can reach the bar with the team's current pipeline
(`production-bar`: cut, don't thin). New features are welcome at any stage; "cut, don't thin" means a feature that
can't reach the bar doesn't ship half-done, not that it isn't suggested.

## 2. Search in four directions (web search and fetch)
1. **Recent and upcoming games in the genre and next to it** (last 12-24 months): patch notes, reviews, GDC and
   developer talks, "what made X great" analyses. What mechanic got praised?
2. **What players ask for and never get:** reviews ("I wish..."), forums, Reddit, Steam discussions, wishlists of
   features in comparable games. Unmet wishes are the best features.
3. **New tech that makes something possible now:** engine releases (what's new in the engine version the project
   uses), local AI, physics, procedural tools, hardware features. "Possible this year, impossible two years ago."
4. **What nobody has done:** combine the game's own strengths into something no game ships (its setting, its systems,
   its AI characters). Search to check it really doesn't exist; if something close exists, say what it is and how
   this would differ. A search can't prove that nothing exists: say "new as far as these searches show" and list the
   queries, never "nobody has ever done this".
Read the sources you cite. Note the date: prefer recent.

## 3. Turn findings into features
For each candidate, write a one-line pitch in the player's terms ("You can...", "The town remembers..."). Then score:
- **Fun / wow:** does it create stories players tell? (1-5)
- **Fit:** which pillar it feeds; does it make the core loop deeper rather than wider? (1-5)
- **Novelty:** proven (others do it well), fresh (few do it), or new (nobody does it, with the search that shows it).
- **Cost:** small (days), medium (weeks), large (months), and what it needs (art, voice, downloads, money).
- **Risk:** what could break or bloat; how to test it cheaply first (a prototype, a greybox, one character).

## 4. Suggest
Give as many features as are worth it, ranked; there is no fixed number. Include **new** ones and a **small** one
that can ship this week when the search finds them, but never relabel a proven idea as new or pad the list to look
long; if the search found only one new idea, say so:
```
**Feature**: one-line pitch.
**Example**: "Neighbors remember the last thing you did for them and greet you with it" - not "better NPCs".
**Why it's good**: what players feel; the evidence (links, dates).
**Novelty**: proven / fresh / new (what you searched to know).
**Fit**: pillar it feeds.
**Cost and risk**: size, what it needs, cheapest test.
**Reaches the bar?**: yes with the current pipeline / needs new art, tech or people (say which).
```
Recommend which one to do first and why. Save the list in the project (e.g. `docs/ideas.md`) so ideas aren't lost.

## Rules
- Suggest freely: growing the game is the point. The owner decides what goes in and when.
- Borrow mechanics and ideas, never content: no copying another game's characters, story, maps, names, art or music.
- Say what each feature needs that costs money, downloads or accounts; those need the owner's OK.
- Don't pad the list: five strong ideas beat twenty weak ones.
- One idea the owner already rejected doesn't come back unless something new changes it.
