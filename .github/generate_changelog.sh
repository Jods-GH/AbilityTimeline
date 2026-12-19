#!/bin/bash

version=$( git describe --tags --always )
tag=$( git describe --tags --always --abbrev=0 )

if [ "$version" = "$tag" ]; then # on a tag
  current="$tag"
  previous=$( git describe --tags --abbrev=0 HEAD~ )
  if [[ $previous == *beta* ]]; then
    if [[ $tag == *beta* ]]; then
      previous=$( git describe --tags --abbrev=0 HEAD~ )
    else
      previous=$( git describe --tags --abbrev=0 --exclude="*beta*" HEAD~ )
    fi
  else
    previous=$( git describe --tags --abbrev=0 HEAD~ )
  fi
else
  current=$( git log -1 --format="%H" )
  previous="$tag"
fi

date=$( git log -1 --date=short --format="%ad" )
url=$( git remote get-url origin | sed -e 's/^git@\(.*\):/https:\/\/\1\//' -e 's/\.git$//' )

echo -ne "# [${version}](${url}/tree/${current}) ($date)\n\n[Full Changelog](${url}/compare/${previous}...${current})\n\n" > "CHANGELOG.md"

# lightweight tags have no message of their own, only the one of the tagged commit
if [ "$version" = "$tag" ] && [ "$( git cat-file -t "$tag" )" = "tag" ]; then
  highlights=$( git cat-file -p "$tag" \
    | sed '1,/^$/d' \
    | awk '
      BEGIN { skip = 0 }
      /^gpgsig[[:space:]]/ { skip = 1; next }
      /^[[:space:]]*-----BEGIN PGP/ { skip = 1; next }
      /^[[:space:]]*-----END PGP/ { skip = 0; next }
      skip == 0 { print }
    ' )
  echo -ne "## Highlights\n\n${highlights}\n\n## Commits\n\n" >> "CHANGELOG.md"
fi

# the automated data commits are only listed once, no matter how often they ran
git log --no-merges --reverse --format="%an <%ae>%x09%s" "$previous..$current" \
  | awk -F '\t' '
    index($2, "chore: update encounter, cooldown and boss timing data") == 1 && seen++ { next }
    { printf "Author: %s\n\n    %s\n\n", $1, $2 }
  ' \
  | git shortlog | sed -e  '/^\w/G' -e 's/^      /- /' >> "CHANGELOG.md"
