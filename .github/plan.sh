set -euo pipefail
[[ $LATEST =~ ^(v[0-9]+\.[0-9]+\.)([0-9]+)$ ]]
version=${BASH_REMATCH[1]}$((10#${BASH_REMATCH[2]}+1))
git merge-base --is-ancestor "$LATEST" HEAD
if [[ $GITHUB_EVENT_NAME == push ]]; then
  for base in "$BEFORE" "$LATEST"; do
    if git diff --quiet "$base" HEAD -- '*.go' go.mod go.sum internal/scaffold/starter internal/site/builtin vendor LICENSE ':!**/*_test.go' ':!*_test.go'; then
      echo "No build changes since $base"
      exit 0
    else
      test $? = 1
    fi
  done
fi
echo "version=$version" >> "$GITHUB_OUTPUT"
echo "latest=$LATEST" >> "$GITHUB_OUTPUT"
