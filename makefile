default: build

.include ".env"
# in .env
# WEBSITE_S3BUCKET = https://bucket.s3.amazonws.com/path
#   (the pages' images; defaults to the project's Storage)
# WEBSITE_DEST = /var/www/path
# COMMON_ASSETS = /common/assets
#   (the URL prefix shared presentation assets are served from)
# SSH_USER = www
# SSH_HOST = srv.example.org
# SUPABASE_URL = https://ref.supabase.co
# SUPABASE_ANON_KEY = sb_publishable_...
#
# Supabase Auth, read by assets/javascripts/supabase.js. The key is public by
# design. CI supplies both from variables; local builds set them in .env or the environment.
COMMON_ASSETS ?= /common/assets
SUPABASE_URL ?=
SUPABASE_ANON_KEY ?=
SUPABASE_URL := ${SUPABASE_URL:S/"//g}
SUPABASE_ANON_KEY := ${SUPABASE_ANON_KEY:S/"//g}

# migrate-infra's originals step copies these under the same keys.
WEBSITE_S3BUCKET ?= ${SUPABASE_URL}/storage/v1/object/public/paver-outputs/EnergyAccess/website
# The documents the pages link to sit beside it.
WEBSITE_STORAGE ?= ${WEBSITE_S3BUCKET:H}

# The countries the subscribe form lists; environments with their own
# countries (supabase/seeds/) point this at their project's REST API.
WEBSITE_WORLD ?= https://world.energyaccessexplorer.org

# Storage rejects square brackets in object keys; originals stores this one
# with parentheses instead. Elsewhere its name is left alone.
.if ${WEBSITE_STORAGE:M*supabase.co*}
WEBSITE_EAE_TWO_PAGER = ${WEBSITE_STORAGE}/Documents/EAE 2 pager (Revised).pdf
.else
WEBSITE_EAE_TWO_PAGER = ${WEBSITE_STORAGE}/Documents/EAE 2 pager [Revised].pdf
.endif

BIN = ./bin
DIST = ./dist

check-supabase:
	@ test -n "${SUPABASE_URL}" && test -n "${SUPABASE_ANON_KEY}" || { echo "SUPABASE_URL and SUPABASE_ANON_KEY must be set in .env or CI variables" >&2; exit 1; }

build: check-supabase deps mustache
	@ printf "%s" ${COMMON_ASSETS} > templates/common-assets.mustache
	@ printf 'export default "%s";\n' ${COMMON_ASSETS} > assets/javascripts/common-assets.js
	@ printf "%s" ${WEBSITE_S3BUCKET} > templates/s3bucket.mustache
	@ printf "%s" ${WEBSITE_STORAGE} > templates/storage.mustache
	@ printf '%s' "${WEBSITE_EAE_TWO_PAGER}" > templates/eae-two-pager.mustache
	@ printf '{"url": "%s", "key": "%s", "world": "%s"}' ${SUPABASE_URL} ${SUPABASE_ANON_KEY} ${WEBSITE_WORLD} > templates/supabase.mustache
	@ ${BIN}/build

mustache:
	@ go get
	@ go build -o mustache mustache.go

clean:
	@ rm -rf assets/lib ${DIST}

deps:
	@ mkdir -p assets/lib/fonts
	@ DEST=assets/lib ${BIN}/deps

sync:
.ifndef WEBSITE_DEST
.error "WEBSITE_DEST command is not defined. Hej då."
.endif

	@ rsync -OPrv \
		--checksum \
		--copy-links \
		${DIST}/ \
		${SSH_USER}@${SSH_HOST}:${WEBSITE_DEST}

deploy: build sync

.PHONY: build check-supabase deps
