# Release checklist
1. Merge every pull request for the release.
2. Tag the commit that goes live: git tag -a vX.Y.Z -m "Shop X.Y.Z"
3. Push the tag. The pipeline deploys it.
4. During a release, call Arjun first, then Sam.
