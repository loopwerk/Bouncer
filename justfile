# Start Bouncer with bouncer.config.yml
run:
    pnpm dev

# Run all unit tests
test:
    pnpm test

# Fix lint and formatting problems that ESLint can fix
format:
    pnpm format

# Lint, check formatting, and type check
check:
    pnpm check

# Sets the version in package.json, commits it and pushes it with a matching tag, which publishes the release.
release version:
    pnpm version {{version}} --no-git-tag-version
    git commit -m "Release {{version}}" package.json
    git tag {{version}}
    git push --atomic origin HEAD {{version}}