# Gantt chart

Use `@startgantt` ... `@endgantt`. Syntax is near-natural language.

## Setup
```
Project starts 2020-07-01
saturday are closed
sunday are closed
2020-07-13 is closed
```
Scale: `projectscale weekly` (daily, weekly, monthly).

## Tasks (names in square brackets)
```
[Design] requires 10 days
[Design] starts 2020-07-01 and ends 2020-07-10
[Build] starts at [Design]'s end and requires 5 days
[Test] starts D+15 and requires 1 week
```
Units: `days`, `weeks`. Alias: `[Design] as [D]`.

## Dependencies
`[Test] starts at [Build]'s end` ; `[A] -> [B]` (B after A).

## Milestone
`[Release] happens 2020-08-01` or `[Release] happens at [Test]'s end`.

## Progress and color
`[Design] is 40% completed` ; `[Design] is colored in Lavender/LightBlue`.

## Resources
`[Design] on {Alice} {Bob}`.

## Separator
`-- Phase 2 --`

## Example
```
@startgantt
Project starts 2024-01-01
[Design] requires 10 days
[Build] starts at [Design]'s end and requires 15 days
[Test] starts at [Build]'s end and requires 5 days
[Release] happens at [Test]'s end
[Design] is 100% completed
@endgantt
```
