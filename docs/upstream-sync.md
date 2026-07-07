# Upstream Sync Process

AgentSeek Phoenix should stay close to Phoenix upstream and keep its
OceanBase seekdb integration as a narrow distribution layer.

## Cadence

- Check upstream Phoenix weekly.
- Publish a stable AgentSeek Phoenix image monthly or when an upstream security
  or compatibility fix is needed.
- Promote AgentSeek template defaults only after the AgentSeek Phoenix release
  has passed smoke tests.

## Weekly Check

The scheduled workflow compares `UPSTREAM_VERSION` with the latest upstream
Phoenix release. When upstream has moved, it opens a tracking issue for the
sync.

The sync owner should:

1. Record the upstream Phoenix tag or commit.
2. Rebuild the image.
3. Reapply or regenerate patches under `patches/`.
4. Run the local smoke test.
5. Update `UPSTREAM_VERSION`.
6. Publish a versioned image when compatibility is verified.

## Required Validation

Before merging an upstream sync:

- Phoenix starts and serves HTTP on `6006`.
- OceanBase seekdb is healthy on `2881`.
- `PHOENIX_SQL_DATABASE_URL=mysql://root@seekdb:2881/phoenix` connects.
- AgentSeek can export spans to `http://phoenix:6006/v1/traces`.
- Existing AgentSeek template compose files require no runtime contract change.

## Drift Policy

If a patch fails for two consecutive upstream versions, decide whether to:

- upstream the change to Phoenix;
- replace the patch with runtime configuration;
- freeze AgentSeek Phoenix on the last verified upstream version.

Do not let the patch queue grow without a matching compatibility reason.
