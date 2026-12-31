# rclone is the only way to the clouds

The project was set up for `rsync`, but the clouds it works with have no shell
or rsync endpoint, only their own APIs. Every script therefore drives the
`rclone` binary, which also owns sign-in: tokens stay in rclone's config, and
the console never asks for, reads or stores credentials.

## Considered Options

- **rsync**: cannot reach these clouds without mounting them first.
- **Each cloud's own API or SDK**: separate sign-in, retries and rate limiting
  to write and maintain for every cloud.

## Consequences

- A cloud that is not configured is set up by the user in rclone; the console
  only points to the documentation.
- How well two files can be compared depends on the hashes rclone offers for
  both clouds. Where there is no common hash, only the size is compared, and
  the console has to say so.
