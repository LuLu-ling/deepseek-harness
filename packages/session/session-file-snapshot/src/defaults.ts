/** How many trees one worktree keeps when `historyLimit` is omitted. */
export const DEFAULT_HISTORY_LIMIT = 100

/** How many bytes the snapshot root may use when `diskLimitBytes` is omitted. 5 GiB. */
export const DEFAULT_DISK_LIMIT_BYTES = 5 * 1024 * 1024 * 1024

/** How long one tree is kept when `maxAgeMs` is omitted. Matches a 7-day prune. */
export const DEFAULT_MAX_AGE_MS = 7 * 24 * 60 * 60 * 1000

/** How often a timed sweep runs when `gcIntervalMs` is omitted. Matches an hourly cleanup. */
export const DEFAULT_GC_INTERVAL_MS = 60 * 60 * 1000
