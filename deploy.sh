#!/bin/sh
# Updates the live Quorum server, then removes the images the update left
# behind. Change the image versions in docker-compose.yml, then run:
#
#   ./deploy.sh                  update every service
#   ./deploy.sh quorum_server    update only the named services
#
# Old versions (for example andreasstefik/quorum:14.0.4 after moving to a
# newer one) keep their names, so they are not "dangling" and a plain prune
# would leave them. Removing every image no container uses clears them.
set -e

cd "$(dirname "$0")"

# Fetch the images first, so an image republished under the same tag is
# picked up too.
docker compose pull "$@"

docker compose up -d "$@"

# Remove every image that no container uses. Containers and volumes
# (including the database) are not touched.
docker image prune -a -f
