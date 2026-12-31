# Cloud Manager

An interactive console that copies files between the owner's clouds and checks
what is already backed up, so that nothing is deleted before a copy exists.

## Language

### Clouds and flows

**Cloud**:
A storage account the console can reach because it is configured in rclone.
_Avoid_: Remote, provider, disk

**Main cloud**:
The cloud that holds the complete archive. Other clouds may drift from it and
lag behind.
_Avoid_: Master, primary

**Flow**:
One of the end-to-end jobs the user picks in the console.
_Avoid_: Scenario, pipeline, script

**Cloud copy**:
The flow that brings a folder in one cloud up to date with a folder in another.
_Avoid_: Sync, mirror, migration

**Google Photos check**:
The flow that decides, for every photo in a takeout, whether it can be deleted
from Google Photos.
_Avoid_: Photo sync, photo migration

**Source**:
The cloud folder or takeout that files are read from. It is never changed.
_Avoid_: Origin, from

**Target**:
The cloud folder that files are copied to and compared against.
_Avoid_: Destination, mirror

### Comparing files

**Content match**:
Two files proven identical by a hash both sides support.
_Avoid_: Exact match, duplicate

**Size match**:
Two files at the same path with the same size, where no common hash exists. It
is weaker evidence than a content match.
_Avoid_: Match (unqualified)

**Missing file**:
A file that is in the source but not in the target.
_Avoid_: Lost file

**Renamed file**:
A missing file and a target-only file that appear to be the same file under two
names or paths. The user decides whether to copy it again.
_Avoid_: Moved file, corrupted name

**Target-only file**:
A file that is in the target but not in the source. It is reported and kept.
_Avoid_: Extra, orphan

**Conflict**:
A file present at the same path on both sides with different content. The user
decides what happens to it.
_Avoid_: Differ, mismatch

**Previous version**:
The target's copy of a file, set aside when a conflict is resolved by replacing
it.
_Avoid_: Backup, quarantine

### Google Photos

**Takeout**:
An unpacked Google Takeout export of Google Photos. It is a snapshot: photos
added after its date are not covered.
_Avoid_: Dump, archive

**Safe to delete**:
The group of photos in a takeout that have a content match in the target,
or that the user has accepted as already backed up.
_Avoid_: Done, synced

**Needs backup**:
The group of photos in a takeout for which the target has neither the same
content nor the same file name.
_Avoid_: Missing, new

**Disputed**:
The group of photos in a takeout for which the target has the same file name
but different content. The user decides.
_Avoid_: Conflict, uncertain

**Accepted**:
A disputed photo the user has ruled to be already backed up, although the
target's copy differs. It counts as safe to delete and stays marked as a manual
decision.
_Avoid_: Ignored, skipped

**Motion clip**:
The short video part of a phone's motion photo, which a takeout holds as a
separate `.MP` file.
_Avoid_: MP file, live photo
