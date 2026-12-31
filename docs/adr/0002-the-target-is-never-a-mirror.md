# The target is never a mirror of the source

The main cloud holds the complete archive, while other clouds may drift, lag
behind or be emptied to free space. A mirroring copy (`rclone sync`) would
then delete the only remaining copy of a file. The console therefore only adds
to the target: target-only files are reported and kept, and replacing a file in
a conflict needs the user's decision and sets the previous version aside.

## Consequences

- The console has no operation that permanently deletes a file, in a cloud or
  on the local disk. Deleting photos from Google Photos is done by the user from
  a report.
- The target accumulates files that were deleted or renamed in the source.
- Every change is shown as a plan first and runs only after the user confirms.
