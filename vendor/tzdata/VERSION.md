The IANA time zone database, release 2026f, public domain
(https://www.iana.org/time-zones), and Unicode CLDR 49's list of the names that Windows
has for time zones (Unicode License v3, `LICENSE-UNICODE`).

Windows has no such database, so a program for Windows that uses `time.zone` carries this
one, about 240 KB. Programs for other systems read the system's own, and get nothing from
here.

| File | What it is |
|---|---|
| zones.c | the database as one array of bytes, written by `tools/ztzdata` from the release. `lib/system/time/zonecopy.z` reads it and says how it is laid out |
| signer.asc | the public key of the database's coordinator, Paul Eggert, which signs the releases: fingerprint 7E37 92A9 D8AC F7D6 33BC 1588 ED97 E90E 62AA 7E34 |
| LICENSE-UNICODE | the licence of CLDR's data |

Vendored from:

- https://data.iana.org/time-zones/releases/tzdata2026f.tar.gz, whose signature `ztzdata`
  checks with the key above
- https://raw.githubusercontent.com/unicode-org/cldr/release-49-1/common/supplemental/windowsZones.xml,
  SHA-256 5f902f94106a396cb7774f0b0e1ca4dfecb686494045350c0b4935d378e3913b

## How it is built

`zc` compiles zones.c on demand, the first time a program for Windows that uses
`time.zone` is linked, and keeps the object in its cache.

`ztzdata` compiles the release's zones with `zic -b slim`. It takes the zones of the file
`backzone` that `zone.tab` lists (the release's `PACKRATDATA=backzone
PACKRATLIST=zone.tab`), as Linux distributions do, so that a program gets the same answers
on both systems: without them, some zones have the rules of another zone for the years
before 1970.

## Is there a newer release?

There are a few releases a year, and a country can change its clocks with little notice.

- `make tz-check` asks IANA. Run it before a release of zerolang.
- `make ci` ends with a note when the computer it runs on has a newer release than this.
- `make tzdata-guard`, a part of `make ci`, checks that zones.c is whole and that the
  `time` unit reads each zone in it. It doesn't ask whether there is a newer one.

## Upgrading

1. Read the release's NEWS on https://www.iana.org/time-zones for anything that isn't a
   change to a zone.
2. Where CLDR has a newer release too, take its tag and the SHA-256 of its
   windowsZones.xml. Otherwise use those above.
3. From the repository root, with curl, gpg, tar, awk and zic installed, and DIR a
   directory for the downloads:

       make out/ztzdata
       out/ztzdata vendor 2026f 49-1 <sha-256 of windowsZones.xml> DIR

4. Change the release and the hash in this file, and run `make tzdata-guard`.
