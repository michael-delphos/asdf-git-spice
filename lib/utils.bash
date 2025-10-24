#!/usr/bin/env bash

set -euo pipefail

GH_REPO="https://github.com/abhinav/git-spice"
TOOL_NAME="git-spice"
# shellcheck disable=SC2034
TOOL_TEST="gs --version"

fail() {
	echo -e "asdf-$TOOL_NAME: $*"
	exit 1
}

curl_opts=(-fsSL)

if [ -n "${GITHUB_API_TOKEN:-}" ]; then
	curl_opts=("${curl_opts[@]}" -H "Authorization: token $GITHUB_API_TOKEN")
fi

sort_versions() {
	sed 'h; s/[+-]/./g; s/.p\([[:digit:]]\)/.z\1/; s/$/.z/; G; s/\n/ /' |
		LC_ALL=C sort -t. -k 1,1 -k 2,2n -k 3,3n -k 4,4n -k 5,5n | awk '{print $2}'
}

list_github_tags() {
	git ls-remote --tags --refs "$GH_REPO" |
		grep -o 'refs/tags/.*' | cut -d/ -f3- |
		sed 's/^v//'
}

list_all_versions() {
	list_github_tags
}

get_platform_arch() {
	local os arch

	# Detect OS
	case "$(uname -s)" in
	Linux) os="Linux" ;;
	Darwin) os="Darwin" ;;
	MINGW* | MSYS* | CYGWIN*) os="Windows" ;;
	*) fail "Unsupported operating system: $(uname -s)" ;;
	esac

	# Detect architecture
	case "$(uname -m)" in
	x86_64) arch="x86_64" ;;
	aarch64 | arm64) arch="arm64" ;;
	armv7*) arch="armv7" ;;
	armv6*) arch="armv6" ;;
	armv5*) arch="armv5" ;;
	*) fail "Unsupported architecture: $(uname -m)" ;;
	esac

	# Special case: Linux ARM64 uses "aarch64" instead of "arm64"
	if [ "$os" = "Linux" ] && [ "$arch" = "arm64" ]; then
		arch="aarch64"
	fi

	echo "${os}-${arch}"
}

download_release() {
	local version filename url platform_arch
	version="$1"
	filename="$2"

	# Find the latest version if "latest" is specified
	if [ "$version" = "latest" ]; then
		version=$(list_all_versions | sort_versions | tail -n1)
		if [ -z "$version" ]; then
			fail "No releases found for $TOOL_NAME."
		fi
		echo "Using latest version: $version"
	fi

	platform_arch=$(get_platform_arch)
	url="$GH_REPO/releases/download/v${version}/git-spice.${platform_arch}.tar.gz"

	echo "* Downloading $TOOL_NAME release $version for ${platform_arch}..."
	curl "${curl_opts[@]}" -o "$filename" -C - "$url" || fail "Could not download $url"
}

install_version() {
	local install_type="$1"
	local version="$2"
	local install_path="${3%/bin}/bin"

	if [ "$install_type" != "version" ]; then
		fail "asdf-$TOOL_NAME supports release installs only"
	fi

	(
		mkdir -p "$install_path"
		cp -r "$ASDF_DOWNLOAD_PATH"/* "$install_path"

		local tool_cmd
		tool_cmd="$(echo "$TOOL_TEST" | cut -d' ' -f1)"
		test -x "$install_path/$tool_cmd" || fail "Expected $install_path/$tool_cmd to be executable."

		echo "$TOOL_NAME $version installation was successful!"
	) || (
		rm -rf "$install_path"
		fail "An error occurred while installing $TOOL_NAME $version."
	)
}
