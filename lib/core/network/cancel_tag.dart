/// Groups of requests cancelled together. Add one value per screen or flow
/// whose requests should die when the user leaves.
enum CancelTag { feed, search, upload, download, posts }
