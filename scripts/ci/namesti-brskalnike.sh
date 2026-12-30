#!/usr/bin/env bash
# Brskalniki Playwright in njihovi sistemski paketi v GitHub Actions (testi.yml): bash scripts/ci/namesti-brskalnike.sh chromium [webkit]
# Brskalniki so v ~/.cache/ms-playwright, paketi .deb v $APT_ARHIV (oboje iz actions/cache).
#
# Zakaj ne le »playwright install --with-deps« (merjeno 30. 12. 2026, 95 PR-jev: 26 od 1.140 namestitev nad 1 min 30 s):
# - ključ predpomnilnika je bil po mesecu in se ni osvežil; ko je Ubuntu sredi meseca izdal nove različice, jih je vsak
#   posel do konca meseca znova prenašal (112 od 222 MB), Azurjevo ogledalo pa včasih pošilja le s ~50 kB/s;
# - »apt-get install« je nadgradil tudi pakete, ki jih slika že ima (libatomic1 → ves gcc-14, g++-14, gfortran-14).
# Zato: 1. če paketi iz predpomnilnika zadoščajo, namestitev brez omrežja; 2. sicer prenos samo manjkajočih, v kratkih
# poskusih (preneseno ostane, nova povezava je pogosto hitra), od 3. poskusa z drugega ogledala; 3. v mapi ostanejo le
# res nameščene različice. Ključ predpomnilnika je različica slike (ImageVersion): zanjo je seznam paketov vedno enak.
set -uo pipefail
[ $# -ge 1 ] || { echo "Uporaba: $0 chromium [webkit]"; exit 2; }
ARHIV="${APT_ARHIV:-$HOME/apt-arhiv}"
mkdir -p "$ARHIV"
export DEBIAN_FRONTEND=noninteractive
APT=(sudo DEBIAN_FRONTEND=noninteractive timeout -k 10)

pocisti() { # prekinjen apt ne sme držati zaklepa ali pustiti napol nameščenih paketov
  sudo pkill -9 -x 'apt-get|apt|dpkg' || true
  sleep 1
  sudo rm -f /var/lib/dpkg/lock-frontend /var/lib/dpkg/lock /var/lib/apt/lists/lock "$ARHIV/lock"
  sudo DEBIAN_FRONTEND=noninteractive timeout 3m dpkg --configure -a --force-confdef --force-confold || true
  sudo DEBIAN_FRONTEND=noninteractive timeout 3m apt-get -f install -y || true # napol nameščen paket bi sicer ustavil vse naslednje poskuse
}
manjka() { # paketi iz seznama Playwrighta, ki niso nameščeni
  local p
  for p in $PAKETI; do
    [ "$(dpkg-query -W -f='${db:Status-Status}' "$p" 2>/dev/null)" = installed ] || echo "$p"
  done
}
zakljuci() {
  local ime razl deb n=0
  # samo različice, ki so zdaj nameščene: mapa ne raste in ne vsebuje zastarelih paketov
  for deb in "$ARHIV"/*.deb; do
    [ -e "$deb" ] || continue
    IFS='|' read -r ime razl < <(dpkg-deb -W --showformat='${Package}:${Architecture}|${Version}\n' "$deb" 2>/dev/null)
    [ -n "${ime:-}" ] && [ "$(dpkg-query -W -f='${Version}' "${ime%:all}" 2>/dev/null)" = "$razl" ] && { n=$((n + 1)); continue; }
    sudo rm -f "$deb"
  done
  # actions/cache shrani mapo kot uporabnik runner: brez zaklepa in mape partial (_apt, 0700)
  sudo rm -rf "$ARHIV/partial" "$ARHIV/lock"
  sudo chmod -R a+rX "$ARHIV"
  echo "Sistemski paketi so nameščeni ($1), v predpomnilniku jih je $n, trajanje $SECONDS s"
  exit 0
}

# Brskalniki (navadno že v predpomnilniku: nič prenosa)
for poskus in 1 2 3; do
  timeout -k 10 5m npx playwright install "$@" && break
  [ "$poskus" = 3 ] && { echo "::error::Prenos brskalnikov ni uspel v 3 poskusih"; exit 1; }
  echo "::warning::Prenos brskalnikov: poskus $poskus ni uspel ali je potekel (5 min)"
done

# Seznam paketov pove Playwright sam: njegov »install-deps« zaženemo z nadomestnim sudo, ki ukaz le zapiše
# (sh -c "apt-get update&& apt-get install -y --no-install-recommends <paketi>").
nad=$(mktemp -d)
printf '#!/bin/sh\necho "$*" > "%s/ukaz"\n' "$nad" > "$nad/sudo"
chmod +x "$nad/sudo"
PATH="$nad:$PATH" npx playwright install-deps "$@" >/dev/null
PAKETI=$(sed -n 's/.*--no-install-recommends //p' "$nad/ukaz" 2>/dev/null | tr -d '"')
rm -rf "$nad"
[[ "$PAKETI" =~ ^[a-z0-9][a-z0-9.+\ -]+$ ]] || { echo "::error::Seznama paketov Playwrighta ni mogoče prebrati: »$PAKETI«"; exit 1; }
echo "Paketov: $(echo "$PAKETI" | wc -w), manjka: $(manjka | wc -l), v predpomnilniku: $(find "$ARHIV" -maxdepth 1 -name '*.deb' | wc -l)"
[ -n "$(manjka)" ] || zakljuci "nič ne manjka"

# 1. Brez omrežja: prazen seznam ogledal (sicer apt raje prenese isto različico z ogledala), le datoteke iz predpomnilnika
if compgen -G "$ARHIV/*.deb" >/dev/null; then
  BREZ=(-o Dir::State::Lists="$(mktemp -d)" -o Acquire::http::Proxy=http://127.0.0.1:9 -o Acquire::https::Proxy=http://127.0.0.1:9 -o Acquire::Retries=0)
  if "${APT[@]}" 4m apt-get install -y -q "${BREZ[@]}" --no-install-recommends "$ARHIV"/*.deb && [ -z "$(manjka)" ]; then zakljuci "brez omrežja"; fi
  echo "Paketi iz predpomnilnika ne zadoščajo: prenesem manjkajoče."
  pocisti
fi

# 2. Prenos manjkajočih
sudo tee /etc/apt/apt.conf.d/99ci >/dev/null <<APT
Acquire::Retries "3";
Acquire::http::Timeout "20";
Acquire::https::Timeout "20";
Dir::Cache::Archives "$ARHIV/";
APT::Keep-Downloaded-Packages "true";
Binary::apt::APT::Keep-Downloaded-Packages "true";
APT::Get::Upgrade "false";
APT
# apt prenaša kot uporabnik _apt v podmapo partial; brez lastništva opozori »unsandboxed as root« in prenaša kot root.
sudo mkdir -p "$ARHIV/partial"
sudo chown _apt:root "$ARHIV/partial"
for poskus in 1 2 3 4 5 6; do
  if [ "$poskus" = 3 ]; then
    echo "Ogledalo: archive.ubuntu.com namesto azure.archive.ubuntu.com"
    sudo sed -i 's#azure\.archive\.ubuntu\.com#archive.ubuntu.com#g' /etc/apt/apt-mirrors.txt /etc/apt/sources.list /etc/apt/sources.list.d/* 2>/dev/null || true
  fi
  # shellcheck disable=SC2046
  if "${APT[@]}" 2m apt-get update -q \
    && "${APT[@]}" 4m apt-get install -y -q --download-only --no-install-recommends $(manjka) \
    && "${APT[@]}" 5m apt-get install -y -q --no-install-recommends $(manjka) \
    && [ -z "$(manjka)" ]; then
    zakljuci "s prenosom, poskus $poskus"
  fi
  echo "::warning::Namestitev brskalnikov: poskus $poskus ni uspel ali je potekel"
  pocisti
done
echo "::error::Namestitev brskalnikov ni uspela v 6 poskusih"
exit 1
